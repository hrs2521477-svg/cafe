package dao;


import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.naming.Context;
import javax.naming.InitialContext;
import javax.sql.DataSource;


public class OrderItemDAO {



private Connection getConnection()
throws Exception{


Context ctx=new InitialContext();

DataSource ds=
(DataSource)ctx.lookup(
"java:comp/env/jdbc/cafe"
);


return ds.getConnection();

}



public void insert(
int orderId,
int menuId,
int quantity)

throws Exception{


Connection con=getConnection();


String sql=
"INSERT INTO order_items(order_id,menu_id,quantity)"
+
" VALUES(?,?,?)";


PreparedStatement ps=
con.prepareStatement(sql);


ps.setInt(1,orderId);

ps.setInt(2,menuId);

ps.setInt(3,quantity);


ps.executeUpdate();


}

}