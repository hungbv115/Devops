# Bản đồ truy xuất

Dùng file này khi bạn biết chủ đề nhưng chưa nhớ từ khóa. Khi đã có note, chạy `.\tools\index.ps1` và mở `CATALOG.md` để thấy từng bài.

## Theo việc cần làm

| Việc | Mở |
| --- | --- |
| Ghi lại buổi vừa học | `01-course/sessions/` |
| Xem mình đang học tới đâu | `01-course/progress.md` |
| Câu hỏi sẽ hỏi giảng viên | `01-course/questions.md` |
| Bài tập | `01-course/assignments/` |
| Slide, repo mẫu, link | `01-course/resources/` |
| Ôn nhanh | `06-practice/cheatsheets/` |
| Làm lại lab | `06-practice/labs/` |
| Tra lệnh | `07-reference/commands/` |
| Tra lỗi đã gặp | `07-reference/errors/` |
| Tra nghĩa một từ | `07-reference/glossary/` |
| Chưa phân loại | `00-inbox/` |

Luật chọn đúng chỗ: `TAXONOMY.md`.

## Theo chủ đề khóa học

### Nền tảng

- [Linux](02-foundations/linux/README.md) gồm shell, quyền, tiến trình, dịch vụ
- [Mạng](02-foundations/networking/README.md) gồm DNS, HTTP, cổng, gỡ lỗi kết nối
- [Git](02-foundations/git/README.md) gồm lịch sử, nhánh, hợp tác
- [Scripting](02-foundations/scripting/README.md) gồm Bash, Python, YAML cho tự động hóa

### Cách làm việc

- [Practices](03-practices/README.md) gồm vòng phản hồi, môi trường, GitOps, DevSecOps

### Đưa phần mềm tới nơi chạy

- [CI/CD](04-build-and-ship/cicd/README.md)
- [Artifact](04-build-and-ship/artifacts/README.md)
- [Container](04-build-and-ship/containers/README.md)
- [Kubernetes](04-build-and-ship/kubernetes/README.md)
- [Hạ tầng dạng mã](04-build-and-ship/iac/README.md)
- [Cloud](04-build-and-ship/cloud/README.md)
- [Quản lý cấu hình](04-build-and-ship/config-management/README.md)

### Giữ hệ thống sống

- [Giám sát](05-run/observability/README.md)
- [Độ tin cậy](05-run/reliability/README.md)
- [Bảo mật](05-run/security/README.md)

### Tay nghề

- [Lab](06-practice/labs/README.md)
- [Dự án](06-practice/projects/README.md)
- [Cheatsheet](06-practice/cheatsheets/README.md)
- [Xử lý sự cố](06-practice/troubleshooting/README.md)

## Lệnh hay dùng

```powershell
.\tools\new-note.ps1 -Type session -Title "Ten buoi hoc" -Session 01
.\tools\new-note.ps1 -Type concept -Domain kubernetes -Title "Ten khai niem" -Session 01
.\tools\search.ps1 tu-khoa
.\tools\search.ps1 -Status review
.\tools\index.ps1
```

Domain hợp lệ khi tạo concept: `linux`, `networking`, `git`, `scripting`, `practices`, `cicd`, `artifacts`, `containers`, `kubernetes`, `iac`, `cloud`, `config`, `observability`, `reliability`, `security`.
