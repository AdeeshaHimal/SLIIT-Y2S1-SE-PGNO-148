<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Select Seats - ${schedule.movie.title}</title>
    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
</head>
<body class="bg-gray-100 font-sans text-gray-900">
<div class="min-h-screen flex flex-col items-center p-6">

    <h2 class="text-2xl font-bold mb-4">${schedule.movie.title} - ${schedule.showTime}</h2>
    <p class="mb-4">Theater: ${schedule.theater}</p>

    <form method="post" action="${pageContext.request.contextPath}/customer/seats/book">
        <input type="hidden" name="scheduleId" value="${schedule.scheduleId}" />
        <input type="hidden" name="customerName" value="Guest" /> <!-- Replace with logged in user -->

        <c:if test="${not empty layout}">
            <div class="grid gap-1 justify-center mb-4"
                 style="grid-template-columns: repeat(${layout.columns}, 40px);">

                <c:forEach var="i" begin="1" end="${layout.totalSeats}">
                    <c:set var="booked" value="false"/>
                    <c:forEach var="seat" items="${bookedSeats}">
                        <c:if test="${seat.seatNumber == i}">
                            <c:set var="booked" value="true"/>
                        </c:if>
                    </c:forEach>

                    <c:choose>
                        <c:when test="${booked}">
                            <div class="w-10 h-10 bg-red-600 rounded-sm flex items-center justify-center text-white">
                                X
                            </div>
                        </c:when>
                        <c:otherwise>
                            <label>
                                <input type="checkbox" name="seatNumbers" value="${i}" class="hidden">
                                <div class="w-10 h-10 bg-green-500 rounded-sm cursor-pointer hover:bg-green-600 flex items-center justify-center">
                                        ${i}
                                </div>
                            </label>
                        </c:otherwise>
                    </c:choose>
                </c:forEach>
            </div>
        </c:if>

        <button type="submit" class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700">
            Book Selected Seats
        </button>
    </form>

    <c:if test="${param.success != null}">
        <div class="mt-4 p-3 bg-green-100 text-green-800 rounded">
                ${param.success}
        </div>
    </c:if>

</div>

<script>
    // Toggle checkbox visual
    document.querySelectorAll('label > div').forEach(div => {
        div.addEventListener('click', () => {
            const checkbox = div.previousElementSibling;
            checkbox.checked = !checkbox.checked;
            div.classList.toggle('bg-green-500');
            div.classList.toggle('bg-yellow-400');
        });
    });
</script>

</body>
</html>

