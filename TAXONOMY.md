# Luật phân loại

Một sự thật chỉ có một nhà. Buổi học được phép trỏ tới nhà đó. Nếu cùng một giải thích nằm ở hai file, bản sau sẽ lệch và bạn không biết tin bản nào.

## Chọn loại ghi chú

Hỏi: lần sau mình sẽ tìm cái gì?

| Câu hỏi lần sau | type | Nơi lưu |
| --- | --- | --- |
| Buổi đó học những gì? | `session` | `01-course/sessions/` |
| Bài này nộp thế nào? | `assignment` | `01-course/assignments/` |
| Khái niệm này nghĩa là gì, dùng khi nào? | `concept` | Thư mục domain |
| Lệnh này gõ ra sao? | `command` | `07-reference/commands/` |
| Thông báo lỗi này đã gặp và sửa thế nào? | `error` | `07-reference/errors/` |
| Ôn trong 5 phút trước khi làm lab | `cheatsheet` | `06-practice/cheatsheets/` |
| Các bước lab lần này | `lab` | `06-practice/labs/` |
| Bài làm kéo dài nhiều buổi | `project` | `06-practice/projects/` |
| Từ này nghĩa là gì? | `glossary` | `07-reference/glossary/` |
| Sự cố dài, nhiều giả thuyết | `troubleshooting` | `06-practice/troubleshooting/` |
| Chưa chọn được | `inbox` | `00-inbox/` |

Thẻ lệnh và thẻ lỗi giữ ngắn: một lệnh hoặc một lỗi. Bối cảnh dài để ở note buổi học hoặc note xử lý sự cố, rồi gắn link.

Chỉ tách concept khi bạn viết lại được bằng lời của mình, không cần nhìn slide. Nếu chưa được, để bullet trong note buổi học và gắn `status: learning`.

## Chọn domain

| Nếu chủ đề là... | domain | Thư mục |
| --- | --- | --- |
| Shell, tiến trình, quyền, systemd, package | `linux` | `02-foundations/linux/` |
| TCP/IP, DNS, HTTP, cổng, firewall máy | `networking` | `02-foundations/networking/` |
| Commit, nhánh, PR, lịch sử Git | `git` | `02-foundations/git/` |
| Bash, Python, YAML, JSON dùng để tự động hóa | `scripting` | `02-foundations/scripting/` |
| Văn hóa, môi trường, GitOps, DevSecOps, chiến lược nhánh | `practices` | `03-practices/` |
| Pipeline, runner, trigger, chất lượng trước khi merge | `cicd` | `04-build-and-ship/cicd/` |
| Image registry, gói, phiên bản artifact | `artifacts` | `04-build-and-ship/artifacts/` |
| Image, container, Dockerfile, Compose | `containers` | `04-build-and-ship/containers/` |
| Pod, Service, Ingress, Helm, cluster | `kubernetes` | `04-build-and-ship/kubernetes/` |
| Terraform, Pulumi, trạng thái hạ tầng | `iac` | `04-build-and-ship/iac/` |
| Tài khoản cloud, IAM, mạng cloud, dịch vụ nền | `cloud` | `04-build-and-ship/cloud/` |
| Ansible, cấu hình máy sau khi đã có máy | `config` | `04-build-and-ship/config-management/` |
| Metric, log, trace, dashboard, cảnh báo | `observability` | `05-run/observability/` |
| SLO, sự cố, on-call, dung lượng | `reliability` | `05-run/reliability/` |
| Bí mật, quét lỗ hổng, quyền tối thiểu, chuỗi cung ứng | `security` | `05-run/security/` |

## Khi một chủ đề chạm hai domain

Giữ bản giải thích ở domain của **câu hỏi chính**. Domain kia chỉ thêm một dòng và một link.

- `docker build` là thẻ lệnh. Khái niệm "image khác container" nằm ở `containers`.
- Ingress và Service nằm ở `kubernetes`. DNS và HTTP nằm ở `networking`.
- Terraform tạo cụm thì khái niệm cụm nằm ở `kubernetes`, khái niệm state nằm ở `iac`. Note Terraform chỉ link sang.
- GitHub Actions chạy `terraform apply` thì pipeline nằm ở `cicd`, module nằm ở `iac`.
- Quét image trong pipeline: bước pipeline ở `cicd`, mối đe dọa ở `security`.
- Ansible và Terraform: Terraform tạo tài nguyên, Ansible cấu hình phần mềm bên trong. Đừng gộp hai note.

## Khi nào tách thư mục con

Thư mục lá đang đủ cho cả khóa. Khi một domain có hơn khoảng 8 concept và chúng cụm thành nhóm rõ, hãy tạo thư mục con bên trong domain đó. Ví dụ `kubernetes/networking/` chỉ xuất hiện sau khi note mạng của cụm đủ nhiều. Đừng tạo trước.

## Liên kết

Trong mục `related` và trong thân note, dùng link Markdown tương đối:

```markdown
Xem [Pod](../../04-build-and-ship/kubernetes/pod.md).
```

Note buổi học nên có mục "Đã tách" liệt kê concept, lệnh, và lỗi vừa tạo. Đó là đường từ dòng thời gian sang bản đồ kiến thức.

## Thuật ngữ

Từ mới đi vào `07-reference/glossary/` khi bạn cần một định nghĩa một câu. Nếu chủ đề cần giải thích khi nào dùng và khi nào không, đó là concept, không phải mục từ điển.
