# Giải pháp và các bước thực hiện

##  Giải pháp
- Sử dụng IN cho tổng chi phí và diện bệnh nhân để thu ngân có thể nhập dữ liệu vào, sử dụng OUT cho Số tiền cuối cùng và thông báo trạng thái hệ thống để in ra màn hình cho thu ngân có thể dễ dàng kiểm kê và thực hiện tính toán.
### Để tính toán dựa trên diện bệnh nhan tôi dùng IF ELSE để kiểm tra bệnh nhân là BHYT, VIP hay THUONG
- Nếu bệnh nhân diện VIP thì sẽ Giảm 10% tổng chi phí
- Nếu bệnh nhân diện BHYT thì sẽ giảm 80% tổng chi phí
- Nếu bệnh nhân diện THUONG thì sẽ Giữ nguyên tổng chi phí

# Bước thực hiện
- Tôi sẽ tạo ra 1 Procedure để nhận tham số đầu vào để thực hiện tính toán
- Trong Proceduce ấy sẽ nhận 2 tham số vào là tổng chi phí và diện bệnh nhân, 2 tham số ra là số tiền cuối cùng và thông báo trạng thái hệ thống
## Giải Quyết Vấn Đề Lỗi Dữ Liệu: 
- Tôi sẽ dùng IF ELSE để kiểm tra tổng chi phí và diện bệnh nhân có hợp lệ hay không
- Nếu tổng chi phí không hợp lệ <=0 thì sẽ thông báo lỗi 'Lỗi: Chi phí không hợp lệ' và số tiền cuối cùng là 0
- Nếu diện bệnh nhân không hợp lệ NOT IN ('BHYT', 'VIP', 'THUONG' ) thì sẽ thông báo lỗi 'Lỗi: Diện bệnh nhân không hợp lệ' và số tiền cuối cùng là 0
## Giải Quyết Vấn Đề Tính Toán: 
- Dùng IF ELSE để giải quyết tính toán dựa trên diện bệnh nhân
- Nếu là BHYT thì Chi phí cuối cùng = Tổng chi phí * 0.2
- Nếu là VIP thì Chi phí cuối cùng = Tổng chi phí * 0.9
- Nếu là THUONG thì Chi phí cuối cùng = Tổng chi phí
- Và ở mỗi câu lệnh IF tính toán xong sẽ đưa ra thông báo là "Đã tính toán xong"
