let cart = [];

function filterProducts() {
    const keyword = document.getElementById('searchInput').value.toLowerCase();
    document.querySelectorAll('.product-card').forEach(card => {
        const name = card.getAttribute('data-name');
        const id = card.getAttribute('data-id');
        card.style.display = (name.includes(keyword) || id.includes(keyword)) ? 'block' : 'none';
    });
}

function addToCart(element) {
    const maSP = element.getAttribute('data-masp');
    const tenSP = element.getAttribute('data-tensp');
    const gia = parseInt(element.getAttribute('data-gia'));
    const maxTon = parseInt(element.getAttribute('data-ton'));

    const existingItem = cart.find(item => item.maSP === maSP);
    
    if (existingItem) {
        if (existingItem.soLuong < maxTon) {
            existingItem.soLuong++;
        } else {
            alert(`Kho chỉ còn ${maxTon} sản phẩm!`);
            return;
        }
    } else {
        cart.push({ maSP, tenSP, gia, soLuong: 1, maxTon });
    }
    renderCart();
}

function renderCart() {
    const cartContainer = document.getElementById('cart-items');
    cartContainer.innerHTML = '';
    let total = 0;

    if (cart.length === 0) {
        cartContainer.innerHTML = '<div class="text-center text-gray-400 mt-10"><p>Chưa có sản phẩm nào</p></div>';
    } else {
        cart.forEach((item, index) => {
            total += item.gia * item.soLuong;
            cartContainer.innerHTML += `
                <div class="flex justify-between items-center bg-white border border-gray-200 p-3 rounded-lg shadow-sm">
                    <div class="w-1/2">
                        <p class="font-bold text-sm text-gray-800 truncate" title="${item.tenSP}">${item.tenSP}</p>
                        <p class="text-xs text-red-500 mt-1">${item.gia.toLocaleString()} đ</p>
                    </div>
                    <div class="flex items-center gap-2">
                        <button onclick="changeQty(${index}, -1)" class="bg-gray-200 hover:bg-gray-300 w-7 h-7 rounded font-bold text-gray-700">-</button>
                        <input type="number" value="${item.soLuong}" min="1" max="${item.maxTon}" 
                               class="w-12 text-center text-sm font-semibold border border-gray-300 rounded focus:outline-none" 
                               onchange="updateQtyInput(${index}, this.value)">
                        <button onclick="changeQty(${index}, 1)" class="bg-gray-200 hover:bg-gray-300 w-7 h-7 rounded font-bold text-gray-700">+</button>
                        <button onclick="removeItem(${index})" class="text-red-500 hover:text-red-700 ml-2 font-bold text-lg">✖</button>
                    </div>
                </div>
            `;
        });
    }
    document.getElementById('total-price').innerText = total.toLocaleString() + ' đ';
    calcChange();
}

function changeQty(index, delta) {
    const item = cart[index];
    const newQty = item.soLuong + delta;
    if (newQty <= 0) {
        cart.splice(index, 1);
    } else if (newQty > item.maxTon) {
        alert(`Kho chỉ còn ${item.maxTon} sản phẩm!`);
    } else {
        item.soLuong = newQty;
    }
    renderCart();
}

function updateQtyInput(index, newValue) {
    const item = cart[index];
    let qty = parseInt(newValue); 
    if (isNaN(qty) || qty <= 0) {
        qty = 1;
    } else if (qty > item.maxTon) {
        alert(`Kho chỉ còn ${item.maxTon} sản phẩm!`);
        qty = item.maxTon;
    }
    item.soLuong = qty;
    renderCart();
}

function removeItem(index) {
    cart.splice(index, 1);
    renderCart();
}

function calcChange() {
    const totalStr = document.getElementById('total-price').innerText;
    const total = parseInt(totalStr.replace(/[^0-9]/g, '')) || 0;
    const tienKhachDua = parseInt(document.getElementById('tienKhachDua').value) || 0;
    const tienThua = tienKhachDua - total;
    
    const elTienThua = document.getElementById('tienThua');
    if (tienThua >= 0) {
        elTienThua.innerText = tienThua.toLocaleString() + ' đ';
        elTienThua.className = "font-bold text-cyan-600";
    } else {
        elTienThua.innerText = "Khách đưa thiếu!";
        elTienThua.className = "font-bold text-red-500";
    }
}

function submitCheckout() {
    if (cart.length === 0) {
        return alert('Giỏ hàng đang trống! Vui lòng chọn sản phẩm.');
    }

    const totalStr = document.getElementById('total-price').innerText;
    const total = parseInt(totalStr.replace(/[^0-9]/g, '')) || 0;
    const tienKhachDua = parseInt(document.getElementById('tienKhachDua').value) || 0;

    if (tienKhachDua < total) {
        return alert('Tiền khách đưa không đủ để thanh toán!');
    }

    const elSdt = document.getElementById('sdt');
    // Kiểm tra an toàn: Nếu không tìm thấy ô nhập SĐT thì báo lỗi
    if (!elSdt) {
        return alert("LỖI GIAO DIỆN: Không tìm thấy ô nhập số điện thoại (id='sdt'). Vui lòng kiểm tra lại file pos.ejs!");
    }
    const sdt = elSdt.value.trim();
    
    document.getElementById('cartDataInput').value = JSON.stringify(cart);
    document.getElementById('sdtInput').value = sdt;
    document.getElementById('tienKhachDuaInput').value = tienKhachDua;

    document.getElementById('checkoutForm').submit();
}