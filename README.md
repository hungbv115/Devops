# Kho kiến thức DevOps

Kho này tách ba việc hay bị trộn vào một file ghi chú: **lưu nhanh**, **phân loại đúng chỗ**, và **tìm lại khi cần làm**.

Tên thư mục để tiếng Anh vì đó là từ bạn sẽ gõ khi tìm (`kubernetes`, `cicd`, `terraform`). Phần giải thích để tiếng Việt.

## Ba lớp

| Lớp | Thư mục | Bạn mở khi nào |
| --- | --- | --- |
| Dòng thời gian | `01-course/` | Nhớ buổi học, bài tập, tài liệu giảng viên |
| Bản đồ kiến thức | `02` đến `05` | Hiểu một khái niệm, ôn theo chủ đề |
| Thẻ tra cứu | `06-practice/`, `07-reference/` | Cần lệnh, lỗi, lab, bảng tóm tắt |

Ghi chú buổi học giữ ngữ cảnh lớp. Ghi chú khái niệm giữ điều còn đúng sau khi lớp kết thúc. Hai thứ liên kết với nhau, không chép nguyên đoạn dài sang cả hai nơi.

Việc chưa biết để đâu thì bỏ vào `00-inbox/`. Inbox là chỗ đệm, không phải nơi lưu lâu.

## Sau mỗi buổi học

1. Tạo ghi chú buổi học ngay khi về, khi trí nhớ còn nguyên.
2. Liệt kê lệnh đã chạy, câu hỏi còn mở, và thuật ngữ mới.
3. Tách mỗi khái niệm bạn giải thích lại được thành một note trong đúng domain.
4. Lệnh sẽ dùng lại thì thêm thẻ lệnh. Lỗi đã mất thời gian thì thêm thẻ lỗi.
5. Cập nhật mục lục.

```powershell
.\tools\new-note.ps1 -Type session -Title "CI voi GitHub Actions" -Session 03
.\tools\new-note.ps1 -Type concept -Domain cicd -Title "Pipeline va stage" -Session 03
.\tools\new-note.ps1 -Type command -Domain cicd -Title "gh workflow run"
.\tools\index.ps1
```

## Tìm lại

```powershell
.\tools\search.ps1 pod
.\tools\search.ps1 -Domain kubernetes
.\tools\search.ps1 -Type command -Query kubectl
.\tools\search.ps1 -Tag gitops
.\tools\search.ps1 -Status review
```

Đường dẫn khác:

- `INDEX.md` là bản đồ thư mục, dùng khi bạn chưa nhớ từ khóa.
- `CATALOG.md` là danh sách note thật, sinh bởi `.\tools\index.ps1`.
- `TAXONOMY.md` là luật phân loại khi một chủ đề có thể nằm ở hai chỗ.

`aliases` trong đầu note dành cho cách gọi khác, kể cả tiếng Việt. Ví dụ note "container" có alias `thung chua`, `docker container`. Lệnh `search.ps1` soi cả alias.

## Trạng thái ôn tập

| Status | Ý nghĩa |
| --- | --- |
| `inbox` | Mới gom, chưa chỉnh |
| `learning` | Đang học, chưa giải thích được bằng lời của mình |
| `solid` | Giải thích được, làm lại được |
| `review` | Cần xem lại trước lab, bài tập, hoặc buổi sau |

Trước buổi học hoặc trước lab, chạy `.\tools\search.ps1 -Status review`.

## Cây thư mục

```text
00-inbox/                  ghi nhanh, phân loại sau
01-course/                 lộ trình, buổi học, bài tập, tài liệu
02-foundations/            linux, mạng, git, scripting
03-practices/              văn hóa, quy trình, GitOps, DevSecOps
04-build-and-ship/         CI/CD, artifact, container, Kubernetes, IaC, cloud
05-run/                    giám sát, độ tin cậy, bảo mật
06-practice/               lab, dự án, cheatsheet, xử lý sự cố
07-reference/              thuật ngữ, lệnh, lỗi
_templates/                mẫu ghi chú
tools/                     new-note, search, index
```

Mỗi thư mục lá có `README.md` nói chủ đề nào thuộc về nó và chủ đề nào nên để chỗ khác.

## Đặt tên file

- Khái niệm: `pipeline-va-stage.md`
- Buổi học, lab, bài tập: `2026-11-26-ci-voi-github-actions.md`
- Lệnh và lỗi: một việc một file, tên là lệnh hoặc thông báo lỗi đã rút gọn

`new-note.ps1` tự bỏ dấu và tạo tên này. Sửa tiêu đề trong file nếu cần; tên file giữ ổn định để link không gãy.

## Đầu mỗi note

```yaml
---
title: "Pipeline và stage"
type: concept
domain: cicd
tags: [pipeline, stage]
status: learning
session: "03"
aliases: [giai doan pipeline]
related: []
created: 2026-11-26
updated: 2026-11-26
---
```

`type` và `domain` là hai trục tìm kiếm. `tags` là chi tiết bên trong domain. `related` ghi đường dẫn tương đối tới note khác.

## Việc không để trong kho này

Không lưu token, mật khẩu, kubeconfig, khóa riêng, hay file `.env`. `.gitignore` đã chặn một số mẫu đó. Bí mật thuộc trình quản lý bí mật hoặc kho khóa của máy, không thuộc ghi chú học.

Kho này là thư mục Markdown thuần. Mở bằng editor bất kỳ. Nếu muốn đồ thị liên kết, có thể mở cả thư mục bằng Obsidian; cấu trúc không phụ thuộc vào nó.
