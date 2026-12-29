# prj1-data warehouse from Data with Baraa
building data warehouse
# prj1-data warehouse from Data with Baraa — Dự án Xây dựng Data Warehouse

## Giới thiệu
Dự án ** prj1-data warehouse from Data with Baraa** xây dựng một **Data Warehouse** (kho dữ liệu) hoàn chỉnh nhằm tập trung, làm sạch, chuẩn hóa và tích hợp dữ liệu từ nhiều nguồn khác nhau để phục vụ phân tích và báo cáo kinh doanh (BI).

## Mục tiêu dự án
- Thu thập và lưu trữ dữ liệu thô từ các nguồn dữ liệu đầu vào.
- Thiết kế và triển khai quy trình ETL/ELT để xử lý, làm sạch và chuẩn hóa dữ liệu.
- Mô hình hóa dữ liệu phục vụ truy vấn phân tích (ví dụ: Star Schema / Snowflake Schema gồm bảng Fact và Dimension).
- Đảm bảo chất lượng, tính nhất quán và độ tin cậy của dữ liệu thông qua các kịch bản kiểm thử.
- Cung cấp dữ liệu sẵn sàng cho báo cáo, dashboard và phân tích chuyên sâu.

## Kiến trúc dữ liệu
*(Chỉnh sửa mục này theo đúng kiến trúc bạn sử dụng)*

Dự án được gợi ý tổ chức theo mô hình phân tầng (ví dụ: **Medallion Architecture**):
1. **Bronze Layer (Raw):** Lưu trữ dữ liệu thô nguyên bản từ các file/nguồn trong `datasets/`.
2. **Silver Layer (Cleaned/Transformed):** Làm sạch dữ liệu, xử lý giá trị thiếu/trùng lặp, chuẩn hóa định dạng và kiểu dữ liệu.
3. **Gold Layer (Business/Analytics):** Dữ liệu đã được mô hình hóa (Fact & Dimension) và tổng hợp sẵn để phục vụ báo cáo phân tích.

## Công nghệ sử dụng
- **Hệ quản trị cơ sở dữ liệu / Data Warehouse:** `[Ví dụ: SQL Server / PostgreSQL / MySQL / BigQuery / Snowflake]`
- **Ngôn ngữ & công cụ ETL:** `[Ví dụ: SQL, Python, dbt, Airflow, SSIS]`
- **Công cụ trực quan hóa (BI):** `[Ví dụ: Power BI / Tableau / Looker Studio]`
- **Quản lý mã nguồn:** Git & GitHub

## Cấu trúc thư mục
```text
 prj1-data warehouse from Data with Baraa/
├── datasets/       # Dữ liệu nguồn (CSV, Excel, JSON, ...) phục vụ nạp vào kho dữ liệu
├── docs/           # Tài liệu dự án, sơ đồ kiến trúc, ERD, data dictionary
├── scripts/        # Mã nguồn tạo database, schema và các script ETL/ELT (Bronze/Silver/Gold)
├── tests/          # Các script kiểm thử chất lượng dữ liệu và đối chiếu sau khi xử lý
├── LICENSE         # Giấy phép sử dụng mã nguồn
└── README.md       # Tài liệu tổng quan và hướng dẫn dự án
```

## Hướng dẫn triển khai
1. **Clone repository:**
   ```bash
   git clone [https://github.com/tranleanhkhoa321/prj1-.git](https://github.com/tranleanhkhoa321/prj1-.git)
   cd  prj1-data warehouse from Data with Baraa
   ```
2. **Chuẩn bị môi trường & cơ sở dữ liệu:**
   - Cài đặt `[tên DBMS / công cụ]` và cấu hình kết nối.
   - Kiểm tra dữ liệu đầu vào trong thư mục `datasets/`.
3. **Khởi tạo Data Warehouse:**
   - Chạy lần lượt các script trong thư mục `scripts/` theo thứ tự (tạo database/schema → nạp tầng Bronze → xử lý tầng Silver → xây dựng tầng Gold).
   - *(Liệt kê tên file cụ thể tại đây nếu cần)*
4. **Chạy kiểm thử dữ liệu:**
   - Thực thi các truy vấn/kịch bản trong thư mục `tests/` để kiểm tra khóa chính, giá trị `NULL`, bản ghi trùng lặp và tính chính xác giữa các tầng.

## Tài liệu dự án
Các sơ đồ kiến trúc hệ thống, mô hình dữ liệu (ERD / Star Schema) và từ điển dữ liệu (Data Dictionary) được lưu trữ trong thư mục [`docs/`](./docs).

## Giấy phép
Dự án này được phát hành theo giấy phép nêu trong file [LICENSE](./LICENSE).

## Tác giả
- **tranleanhkhoa321** — [GitHub](https://github.com/tranleanhkhoa321)
