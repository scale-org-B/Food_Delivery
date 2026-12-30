import java.util.Scanner;

import com.tap.daoImpl.UserDAOImpl;
import com.tap.model.User;

public class LAunch {

	public static void main(String[] args) {
		
		Scanner sc = new Scanner(System.in);
		System.out.println("Enter the Details");
		System.out.println("Enter the id");
		int id = sc.nextInt();
		System.out.println("Enter the username");
		String name = sc.next();
		System.out.println("Enter the password");
		String password = sc.next();
		System.out.println("Enter the email");
		String email = sc.next();
		System.out.println("Enter the address");
		String address = sc.next();
		System.out.println("Enter the phonenumber");
		String phnum = sc.next();
		System.out.println("Enter the role");
		String role = sc.next();
		
		User user = new User(id, name, password, email, address, phnum, role);
		UserDAOImpl userDAOImpl = new UserDAOImpl();
		
		int res = userDAOImpl.addUser(user);
		System.out.println(res);

	}

}
