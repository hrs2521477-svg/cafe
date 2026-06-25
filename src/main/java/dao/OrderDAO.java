package dao;


import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.naming.Context;
import javax.naming.InitialContext;
import javax.sql.DataSource;


public class OrderDAO {


private Connection getConnection()
throws Exception{


Context ctx=new InitialContext();


DataSource ds=
(DataSource)ctx.lookup(
"java:comp/env/jdbc/cafe"
);


return ds.getConnection();

}




public int createOrder()
throws Exception{


Connection con=getConnection();


String sql=
"INSERT INTO orders(order_date) VALUES(DEFAULT) RETURNING id";


PreparedStatement ps =
con.prepareStatement(sql);


ResultSet rs =
ps.executeQuery();



rs.next();


return rs.getInt(1);


}


}