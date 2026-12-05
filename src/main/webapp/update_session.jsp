<%@ page language="java" contentType="text/plain; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    request.setCharacterEncoding("UTF-8");
    String category = request.getParameter("category"); 
    String pName = request.getParameter("pname");      

    if (category != null) {
        String sessionName = "cart_" + category; 
        
        if (pName != null && !pName.equals("")) {
            session.setAttribute(sessionName, pName);
            out.print("SAVED");
        } else {
            session.removeAttribute(sessionName);
            out.print("REMOVED");
        }
    }
%>