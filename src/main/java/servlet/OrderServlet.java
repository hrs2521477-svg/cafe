package servlet;


import java.io.IOException;

import dao.OrderDAO;
import dao.OrderItemDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;



public class OrderServlet extends HttpServlet {



protected void doPost(
        HttpServletRequest request,
        HttpServletResponse response)

        throws ServletException, IOException {



    try {


        // get data from menu.jsp

        int menuId =
        Integer.parseInt(
        request.getParameter("menuId")
        );


        int quantity =
        Integer.parseInt(
        request.getParameter("quantity")
        );



        // create order

        OrderDAO orderDAO =
        new OrderDAO();


        int orderId =
        orderDAO.createOrder();



        // insert order item

        OrderItemDAO itemDAO =
        new OrderItemDAO();


        itemDAO.insert(
                orderId,
                menuId,
                quantity
        );



        // move to complete page

        response.sendRedirect(
        "ordermanagement/complete.jsp"
        );



    }catch(Exception e){


        e.printStackTrace();


        throw new ServletException(e);


    }



}


}