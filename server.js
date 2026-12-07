// server.js
const express = require('express');
const session = require('express-session');
const path = require('path');
const multer = require('multer');
const db = require('./config/db');

const app = express();
const PORT = 3000;

// ================= CẤU HÌNH UPLOAD ẢNH (MULTER) =================
const storage = multer.diskStorage({
    destination: function (req, file, cb) {
        cb(null, 'public/uploads/'); // Đảm bảo thư mục này đã tồn tại
    },
    filename: function (req, file, cb) {
        cb(null, Date.now() + '-' + file.originalname);
    }
});
const upload = multer({ storage: storage });
// ================================================================

// Cấu hình Middleware
app.set('view engine', 'ejs');
app.set('views', path.join(__dirname, 'views'));
app.use(express.static('public'));
app.use(express.urlencoded({ extended: true }));
app.use(express.json());

app.use(session({
    secret: 'techgaming_secret_key',
    resave: false,
    saveUninitialized: true
}));

// Middleware kiểm tra đăng nhập
const checkLogin = (req, res, next) => {
    if (req.session.user) next();
    else res.redirect('/');
};

const checkAdmin = (req, res, next) => {
    if (req.session.user && req.session.user.vaiTro === 'Admin') next();
    else res.send("Bạn không có quyền truy cập trang này!");
};

// ================= 1. ROUTES ĐĂNG NHẬP / PHÂN QUYỀN =================
app.get('/', (req, res) => {
    if (req.session.user) return res.redirect('/dashboard');
    res.render('login', { error: null });
});

app.post('/login', async (req, res) => {
    const { username, password } = req.body;
    try {
        const [rows] = await db.query('SELECT * FROM nguoidung WHERE maND = ? AND matKhau = ?', [username, password]);
        if (rows.length > 0) {
            req.session.user = rows[0];
            if (req.session.user.vaiTro === 'Admin') res.redirect('/dashboard');
            else if (req.session.user.vaiTro === 'BanHang') res.redirect('/pos');
            else res.send("Chức năng Kỹ thuật đang phát triển!");
        } else {
            res.render('login', { error: 'Sai tài khoản hoặc mật khẩu!' });
        }
    } catch (err) {
        res.render('login', { error: 'Lỗi kết nối CSDL!' });
    }
});

app.get('/logout', (req, res) => {
    req.session.destroy();
    res.redirect('/');
});

// ================= 2. ROUTES DASHBOARD =================
app.get('/dashboard', checkLogin, checkAdmin, async (req, res) => {
    try {
        const [hd] = await db.query('SELECT COUNT(*) as count, SUM(tongTien - chietKhau) as total FROM hoadon');
        const [kh] = await db.query('SELECT COUNT(*) as count FROM khachhang');
        res.render('dashboard', { 
            user: req.session.user,
            tongHoaDon: hd[0].count || 0,
            doanhThu: hd[0].total || 0,
            tongKhach: kh[0].count || 0
        });
    } catch (err) {
        res.send('Lỗi lấy dữ liệu Dashboard');
    }
});

// ================= 3. ROUTES QUẢN LÝ SẢN PHẨM (CRUD) =================
app.get('/admin/products', checkLogin, checkAdmin, async (req, res) => {
    const [products] = await db.query('SELECT * FROM sanpham ORDER BY maSP DESC');
    res.render('admin_products', { user: req.session.user, products });
});

// Thêm sản phẩm (CÓ UPLOAD ẢNH)
app.post('/admin/products/add', checkLogin, checkAdmin, upload.single('hinhAnh'), async (req, res) => {
    const { maSP, tenSP, loaiSP, gia, soLuongTon } = req.body;
    
    let hinhAnh = '/uploads/default.png'; 
    if (req.file) {
        hinhAnh = '/uploads/' + req.file.filename;
    }

    try {
        await db.query('INSERT INTO sanpham (maSP, tenSP, loaiSP, gia, soLuongTon, hinhAnh) VALUES (?, ?, ?, ?, ?, ?)', 
        [maSP, tenSP, loaiSP, gia, soLuongTon, hinhAnh]);
        res.redirect('/admin/products');
    } catch (err) {
        res.send("Lỗi thêm sản phẩm (Có thể trùng Mã SP): " + err.message);
    }
});

// Xóa sản phẩm
app.get('/admin/products/delete/:maSP', checkLogin, checkAdmin, async (req, res) => {
    try {
        await db.query('DELETE FROM sanpham WHERE maSP = ?', [req.params.maSP]);
        res.redirect('/admin/products');
    } catch (err) {
        res.send("Không thể xóa! Sản phẩm này có thể đã nằm trong Hóa Đơn.");
    }
});
// ================= 4. ROUTES CẬP NHẬT SẢN PHẨM (FORM SUBMIT) =================
app.post('/admin/products/edit/:maSP', checkLogin, checkAdmin, async (req, res) => {
    const maSP = req.params.maSP;
    const { tenSP, gia, soLuongTon } = req.body;
    
    try {
        // Câu lệnh SQL cập nhật thông tin
        await db.query(
            'UPDATE sanpham SET tenSP = ?, gia = ?, soLuongTon = ? WHERE maSP = ?', 
            [tenSP, gia, soLuongTon, maSP]
        );
        // Cập nhật xong thì tự động quay lại trang danh sách (Giống hệt form thanh toán)
        res.redirect('/admin/products');
    } catch (err) {
        console.error(err);
        res.status(500).send("Lỗi cập nhật sản phẩm: " + err.message);
    }
});

// ================= 4. ROUTES POS =================
app.get('/pos', checkLogin, async (req, res) => {
    const [products] = await db.query('SELECT * FROM sanpham WHERE soLuongTon > 0');
    res.render('pos', { user: req.session.user, products: products });
});


// ================= 5. XỬ LÝ THANH TOÁN (FORM SUBMIT) =================
app.post('/checkout', checkLogin, async (req, res) => {
    const cart = JSON.parse(req.body.cartData);
    const sdt = req.body.sdt;
    const tienKhachDua = parseInt(req.body.tienKhachDua);
    const maNV = req.session.user.maND;
    const tenNV = req.session.user.ten;
    const maHD = 'HD' + Date.now(); 

    const connection = await db.getConnection();
    try {
        await connection.beginTransaction();
        
        let tongTien = 0;
        cart.forEach(item => { tongTien += item.gia * item.soLuong; });

        // 1. Tìm khách hàng bằng SĐT (nếu có nhập)
        let maKH = null;
        let tenKH = 'Khách vãng lai';
        if (sdt) {
            const [khRows] = await connection.query('SELECT maKH, tenKH FROM khachhang WHERE sdt = ?', [sdt]);
            if (khRows.length > 0) {
                maKH = khRows[0].maKH;
                tenKH = khRows[0].tenKH;
            }
        }

        // 2. Lưu hóa đơn
        await connection.query('INSERT INTO hoadon (maHD, ngayLap, tongTien, chietKhau, maKH, maND) VALUES (?, NOW(), ?, 0, ?, ?)', 
            [maHD, tongTien, maKH, maNV]);

        // 3. Lưu chi tiết
        for (let item of cart) {
            await connection.query('INSERT INTO chitiethoadon (maHD, maSP, soLuong, donGia, thanhTien) VALUES (?, ?, ?, ?, ?)', 
                [maHD, item.maSP, item.soLuong, item.gia, item.gia * item.soLuong]);
        }

        // 4. Gọi Procedure tính điểm (Nếu có mã KH)
        if (maKH) {
            await connection.query('CALL sp_TichDiemThangHang(?)', [maHD]);
        }

        await connection.commit();
        
        // 5. Lấy dữ liệu Hóa Đơn để in
        const [hdInfo] = await connection.query('SELECT tongTien, chietKhau, DATE_FORMAT(ngayLap, "%d/%m/%Y %H:%i") as ngayLap FROM hoadon WHERE maHD = ?', [maHD]);
        const [cthd] = await connection.query(`
            SELECT c.soLuong, c.donGia, c.thanhTien, s.tenSP 
            FROM chitiethoadon c JOIN sanpham s ON c.maSP = s.maSP 
            WHERE c.maHD = ?`, [maHD]);

        const thanhTien = hdInfo[0].tongTien - hdInfo[0].chietKhau;
        const invoice = {
            maHD: maHD,
            ngayLap: hdInfo[0].ngayLap,
            tenNV: tenNV,
            tenKH: tenKH,
            sdt: sdt,
            chiTiet: cthd,
            thanhTien: thanhTien,
            tienKhachDua: tienKhachDua,
            tienThua: tienKhachDua - thanhTien
        };
                // ĐẶT CONSOLE.LOG Ở ĐÂY NÀY ĐỂ KIỂM TRA:
        console.log("=== KIỂM TRA DỮ LIỆU HÓA ĐƠN ===");
        console.log(invoice);
        console.log("==================================");
        // Lấy lại danh sách sản phẩm mới và render kèm hóa đơn
        const [products] = await db.query('SELECT * FROM sanpham WHERE soLuongTon > 0');
        res.render('pos', { user: req.session.user, products: products, invoice: invoice });

    } catch (err) {
        await connection.rollback();
        console.error(err);
        res.status(500).send("Lỗi thanh toán: " + err.message);
    } finally {
        connection.release();
    }
});

// Khởi chạy
app.listen(PORT, () => console.log(`🚀 Server đang chạy tại http://localhost:${PORT}`));