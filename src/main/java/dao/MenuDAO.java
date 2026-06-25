package dao;


import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import javax.naming.Context;
import javax.naming.InitialContext;
import javax.sql.DataSource;

import bean.Menu;


public class MenuDAO {



private Connection getConnection()
throws Exception{


Context ctx =
new InitialContext();


DataSource ds =
(DataSource)ctx.lookup(
"java:comp/env/jdbc/cafe"
);


return ds.getConnection();

}



public ArrayList<Menu> findAll()
throws Exception{


ArrayList<Menu> list =
new ArrayList<>();


Connection con=getConnection();


String sql=
"SELECT * FROM menu";


PreparedStatement ps =
con.prepareStatement(sql);


ResultSet rs =
ps.executeQuery();



while(rs.next()){


Menu m=new Menu();


m.setId(
rs.getInt("id"));


m.setName(
rs.getString("name"));


m.setCategory(
rs.getString("category"));


m.setPrice(
rs.getInt("price"));


list.add(m);


}


return list;

}

}