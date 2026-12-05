# 💻 COMPUTY - 조립 PC 온라인 견적 및 커뮤니티 웹 서비스

부품 선택부터 **CPU–메인보드 소켓 호환성 검사**, **견적 공유 커뮤니티**, **주문 및 전자 영수증 발급**까지 한 번에 제공하는 JSP/MySQL 기반 조립 PC 플랫폼입니다.

---

## ✨ 주요 기능

### 1. 온라인 견적 및 호환성 검증
- **7개 핵심 부품 카테고리**(CPU, 메인보드, RAM, 그래픽카드, SSD, HDD, 파워서플라이)별 부품 선택 및 실시간 총액 계산
- **Fetch API 기반 세션 동기화**: 선택한 부품 상태를 새로고침 없이 서버 세션과 실시간 연동
- **이중 소켓 호환성 검사**: 클라이언트(즉시 확인) 및 서버(마이페이지 재검증)에서 CPU와 메인보드의 `SOCKET_TYPE` 일치 여부 검증

### 2. 견적 공유 커뮤니티
- **게시글 CRUD 및 파일 업로드**: COS(`MultipartRequest`) 기반 이미지 첨부(최대 10MB) 및 저장된 견적서 연동
- **공지·인기글(BEST) 노출**: 공지사항 및 순 추천수(`LIKE_COUNT - DISLIKE_COUNT`) 상위 게시글 상단 노출
- **비동기 추천/비추천 토글**: JSON 응답 기반 등록·취소·전환 3분기 처리 및 복합 유니크 키로 중복 투표 방지
- **댓글 및 견적 스크랩**: 댓글 등록/삭제 및 타인이 공유한 견적을 내 견적함으로 원클릭 복사(`INSERT INTO ... SELECT`)

### 3. 주문 · 전자 영수증 및 마이페이지
- **견적 연동 주문**: 저장된 견적 데이터를 주문서로 자동 연동하여 배송 정보 입력 및 주문 생성
- **전자 영수증 발급**: 주문 직후 생성된 주문 번호(`RETURN_GENERATED_KEYS`)로 부품별 단가가 포함된 인쇄용 영수증 제공
- **마이페이지**: 내 견적함(호환성 검증·주문·삭제) 및 주문 내역 통합 조회

### 4. 회원 인증 및 다국어 지원
- **세션·쿠키 인증**: 세션 기반 로그인/접근 제어 및 쿠키 기반 아이디 저장(7일)
- **실시간 입력 검증**: Fetch API 비동기 아이디 중복 확인, 정규표현식 실시간 비밀번호 유효성 검사
- **다국어(한/영) 지원**: Jakarta JSTL `fmt` 태그와 리소스 번들을 활용한 회원가입 페이지 언어 전환

---

## 🛠 기술 스택

| 구분 | 기술 |
| :--- | :--- |
| **Backend** | Java 21, JSP (Jakarta Web 5.0), JDBC |
| **Frontend** | HTML5, CSS3, JavaScript (ES6+, Fetch API), Bootstrap 5.3, Bootstrap Icons |
| **Library** | Jakarta JSTL 2.0 (`fmt`), COS (`cos_2.jar`), MySQL Connector/J 8.0.33 |
| **Database** | MySQL 8.x |
| **WAS** | Apache Tomcat 10.1 |

---

## 🗄 데이터베이스 설계

총 7개의 관계형 테이블로 구성되어 있으며, 외래키(`ON DELETE CASCADE`)와 복합 유니크 제약조건으로 데이터 무결성을 유지합니다.

- `MEMBER`: 회원 정보
- `PRODUCT`: 7개 카테고리별 PC 부품 및 소켓 규격(`SOCKET_TYPE`)
- `ESTIMATE`: 사용자별 저장 견적 및 호환성 검증 여부(`COMPATIBLE_YN`)
- `BOARD`: 견적 공유·자유 게시판 (견적 ID 참조, 첨부파일, 공지/추천/댓글 수)
- `BOARD_COMMENT`: 게시글 댓글
- `BOARD_VOTE`: 게시글 추천/비추천 기록 (`UNIQUE(BOARD_NUM, MEMBER_ID)`)
- `ORDERS`: 견적 기반 주문 및 배송 정보

---

## 📂 디렉토리 구조

```text
src/main/
├── java/
│   ├── bundle/          # 다국어 리소스 번들 (message.properties, message_ko.properties)
│   ├── dao/             # ProductRepository (Singleton 패턴 기반 상품 DAO)
│   └── dto/             # Product DTO
└── webapp/
    ├── WEB-INF/lib/     # JSTL, COS, MySQL JDBC 드라이버
    ├── uploads/         # 상품 및 게시글 첨부 이미지
    ├── init.sql         # DB 테이블 생성 및 초기 샘플 데이터 스크립트
    └── *.jsp            # 메인, 견적, 게시판, 주문, 회원 관련 JSP 페이지
```

---

## 🚀 로컬 실행 방법

1. **데이터베이스 생성 및 초기화**
   ```sql
   CREATE DATABASE computercommunity DEFAULT CHARACTER SET utf8mb4;
   USE computercommunity;
   ```
   이후 `src/main/webapp/init.sql` 스크립트를 실행하여 테이블과 초기 데이터를 생성합니다.

2. **DB 접속 정보 설정**
   `src/main/webapp/dbconn.jsp` 파일에서 본인 환경에 맞게 MySQL 계정 정보를 수정합니다.
   ```java
   String url = "jdbc:mysql://localhost:3306/computercommunity?serverTimezone=Asia/Seoul&useUnicode=true&characterEncoding=utf8";
   String db_id = "YOUR_DB_ID";
   String db_pw = "YOUR_DB_PASSWORD";
   ```

3. **서버 실행**
   - Eclipse(Dynamic Web Project)에서 **Apache Tomcat 10.1** 및 **Java 21** 환경으로 배포 후 실행합니다.
   - 브라우저에서 `http://localhost:8080/ComputerCommunity/main.jsp`로 접속합니다.
   - *(테스트 계정: `admin` / `admin` 또는 `hong` / `1111`)*
