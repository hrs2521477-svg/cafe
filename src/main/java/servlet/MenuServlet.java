package servlet;


import java.io.IOException;
import java.util.ArrayList;

import bean.Menu;
import dao.MenuDAO;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;



@WebServlet("/MenuServlet")
public class MenuServlet extends HttpServlet {


    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)

            throws ServletException, IOException {


        try {


            System.out.println("DAO start");


            MenuDAO dao = new MenuDAO();


            ArrayList<Menu> menuList =
                    dao.findAll();



            System.out.println(
                    "Menu count = "
                    + menuList.size()
            );



            request.setAttribute(
                    "menuList",
                    menuList
            );



            RequestDispatcher rd =
                    request.getRequestDispatcher(
                            "/ordermanagement/menu.jsp"
                    );



            rd.forward(
                    request,
                    response
            );



        } catch (Exception e) {


            e.printStackTrace();


            throw new ServletException(e);

        }


    }

}