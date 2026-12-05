package dao;

import java.sql.*;
import dto.Product;

public class ProductRepository {

	private static ProductRepository instance = new ProductRepository();

	public static ProductRepository getInstance() {
		return instance;
	}

	private ProductRepository() {
	}

	// 상품 1개를 가져오는 메서드
	// DB 연결 객체(Connection)는 JSP에서 넘겨받도록 설계 (간단하게 하기 위해)
	public Product getProductById(Connection conn, int pCode) {
		Product product = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;

		try {
			String sql = "SELECT * FROM PRODUCT WHERE P_CODE = ?";
			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, pCode);
			rs = pstmt.executeQuery();

			if (rs.next()) {
				// DB에서 찾은 데이터를 자바 객체(Product)에 옮겨 담기
				product = new Product();
				product.setP_code(rs.getInt("p_code"));
				product.setP_name(rs.getString("p_name"));
				product.setSocket_type(rs.getString("socket_type"));
				product.setDescription(rs.getString("description"));
				product.setCategory(rs.getString("category"));
				product.setPrice(rs.getInt("price"));
				product.setImg_file(rs.getString("img_file"));
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			// 자원 해제 (conn은 닫지 않음)
			try {
				if (rs != null)
					rs.close();
				if (pstmt != null)
					pstmt.close();
			} catch (Exception e) {
			}
		}

		return product; // 객체 리턴 (없으면 null)
	}
}