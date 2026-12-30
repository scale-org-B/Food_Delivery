package com.tap.daoImpl;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.UserDAO;
import com.tap.model.User;
import com.tap.util.DBConnection;

public class UserDAOImpl implements UserDAO {

	private static final String INSERT_USER = "INSERT INTO user (`username`,`password`,`email`,`address`,`phoneNumber`,`role`,`lastLoginDate`,`createdDate`)"
			+ "values(?,?,?,?,?,?,?,?)";
	private String GET_USER = "SELECT * FROM `user` WHERE `userId` = ?";

	@Override
	public int addUser(User user) {
		int res = 0;

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(INSERT_USER);) {

			pstmt.setString(1, user.getUsername());
			pstmt.setString(2, user.getPassword());
			pstmt.setString(3, user.getEmail());
			pstmt.setString(4, user.getAddress());
			pstmt.setString(5, user.getPhoneNumber());
			pstmt.setString(6, user.getRole());
			pstmt.setTimestamp(7, new Timestamp(System.currentTimeMillis()));
			pstmt.setTimestamp(8, new Timestamp(System.currentTimeMillis()));

			res = pstmt.executeUpdate();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return res;
	}

	@Override
	public User getUser(int userId) {
		User u = null;

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement preparedStatement = connection.prepareStatement(GET_USER)) {
			preparedStatement.setInt(1, userId);

			try (ResultSet rs = preparedStatement.executeQuery()) {
				while (rs.next()) {
					int userid = rs.getInt("userId");
					String username = rs.getString("username");
					String password = rs.getString("password");
					String email = rs.getString("email");
					String address = rs.getString("address");
					String phoneNumber = rs.getString("phoneNumber");
					String role = rs.getString("role");
					Timestamp created_date = rs.getTimestamp("createdDate");
					Timestamp lastlogin_date = rs.getTimestamp("lastLoginDate");

					u = new User(userid, username, password, email, address, phoneNumber, role, created_date,
							lastlogin_date);
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return u;
	}

	@Override
	public void updateUser(User user) {
		String UPDATE_USER = "UPDATE `user` SET  `password` = ?, `email` = ?, `address` = ?, `role` = ? where `userId` = ?";

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement preparedStatement = connection.prepareStatement(UPDATE_USER)) {

			preparedStatement.setString(1, user.getPassword());
			preparedStatement.setString(2, user.getEmail());
			preparedStatement.setString(3, user.getAddress());
			preparedStatement.setString(4, user.getRole());
			preparedStatement.setInt(5, user.getUserId());

			preparedStatement.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

	@Override
	public void deleteUser(int userId) {
		String DELETE_USER = "DELETE from `user` where `userId` =? ";

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement preparedstatement = connection.prepareStatement(DELETE_USER)) {

			preparedstatement.setInt(1, userId);
			preparedstatement.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

	@Override
	public List<User> getAllUser() {
		String GETALL_USER = "SELECT * FROM `user`";
		List<User> users = new ArrayList<>();

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement preparedStatement = connection.prepareStatement(GETALL_USER);
				ResultSet rs = preparedStatement.executeQuery()) {

			while (rs.next()) {
				int userid = rs.getInt("userId");
				String username = rs.getString("username");
				String password = rs.getString("password");
				String email = rs.getString("email");
				String address = rs.getString("address");
				String phoneNumber = rs.getString("phoneNumber");
				String role = rs.getString("role");
				Timestamp created_date = rs.getTimestamp("createdDate");
				Timestamp lastlogin_date = rs.getTimestamp("lastLoginDate");

				User u = new User(userid, username, password, email, address, phoneNumber, role, lastlogin_date,
						created_date);
				users.add(u);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return users;
	}

	@Override
	public User getAdmin(String role) {
		String GET_ADMIN = "SELECT * FROM `user` WHERE `role` = ?";
		User u = null;

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement preparedStatement = connection.prepareStatement(GET_ADMIN)) {
			preparedStatement.setString(1, role);

			try (ResultSet rs = preparedStatement.executeQuery()) {
				while (rs.next()) {
					int userid = rs.getInt("userId");
					String username = rs.getString("username");
					String password = rs.getString("password");
					String email = rs.getString("email");
					String address = rs.getString("address");
					String phoneNumber = rs.getString("phoneNumber");
					String role1 = rs.getString("role");
					Timestamp createdDate = rs.getTimestamp("createdDate");
					Timestamp lastLoginDate = rs.getTimestamp("lastLoginDate");

					u = new User(userid, username, password, email, address, phoneNumber, role1, createdDate,
							lastLoginDate);
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return u;
	}

	public User validateUser(String email, String password) {
		String VALIDATE_USER = "SELECT * FROM `user` WHERE `email` = ? AND `password` = ?";
		User u = null;

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement preparedStatement = connection.prepareStatement(VALIDATE_USER)) {
			preparedStatement.setString(1, email);
			preparedStatement.setString(2, password);

			try (ResultSet rs = preparedStatement.executeQuery()) {
				if (rs.next()) {
					int userid = rs.getInt("userId");
					String username = rs.getString("username");
					String userEmail = rs.getString("email");
					String userPassword = rs.getString("password");
					String address = rs.getString("address");
					String phoneNumber = rs.getString("phoneNumber");
					String role = rs.getString("role");
					Timestamp createdDate = rs.getTimestamp("createdDate");
					Timestamp lastLoginDate = rs.getTimestamp("lastLoginDate");

					u = new User(userid, username, userPassword, userEmail, address, phoneNumber, role, createdDate,
							lastLoginDate);
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return u;
	}
}
