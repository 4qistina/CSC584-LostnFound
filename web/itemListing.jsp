<%-- itemListing.jsp --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="java.util.HashMap"%>
<%@page import="java.util.Map"%>

<%
    List<Map<String, String>> items = new ArrayList<Map<String, String>>();

    Map<String, String> item1 = new HashMap<String, String>();
    item1.put("id",          "1");
    item1.put("name",        "Alisa");
    item1.put("reportType",  "Lost");
    item1.put("title",       "Blue Backpack");
    item1.put("category",    "Bag");
    item1.put("color",       "Blue");
    item1.put("location",    "Dataran Cendikia");
    item1.put("date",        "May 20, 2026");
    item1.put("time",        "2:30 PM");
    item1.put("description", "Navy blue backpack with laptop compartment.");
    item1.put("status",      "lost");
    item1.put("image",       "https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=600&q=80");
    items.add(item1);

    Map<String, String> item2 = new HashMap<String, String>();
    item2.put("id",          "2");
    item2.put("name",        "Adam");
    item2.put("reportType",  "Found");
    item2.put("title",       "Case iPhone 15 Pro");
    item2.put("category",    "Electronics");
    item2.put("color",       "Silver");
    item2.put("location",    "Kolej Delima");
    item2.put("date",        "May 19, 2026");
    item2.put("time",        "11:15 AM");
    item2.put("description", "Silver Casing iPhone 15 Pro found near table 5.");
    item2.put("status",      "found");
    item2.put("image",       "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=600&q=80");
    items.add(item2);

    Map<String, String> item3 = new HashMap<String, String>();
    item3.put("id",          "3");
    item3.put("name",        "Amir");
    item3.put("reportType",  "Lost");
    item3.put("title",       "Car Keys");
    item3.put("category",    "Keys");
    item3.put("color",       "Red");
    item3.put("location",    "He and She, FSKM");
    item3.put("date",        "May 18, 2026");
    item3.put("time",        "5:45 PM");
    item3.put("description", "Toyota car keys with red keychain.");
    item3.put("status",      "lost");
    item3.put("image",       "https://images.unsplash.com/photo-1503376780353-7e6692767b70?auto=format&fit=crop&w=600&q=80");
    items.add(item3);

    Map<String, String> item4 = new HashMap<String, String>();
    item4.put("id",          "4");
    item4.put("name",        "Sarah");
    item4.put("reportType",  "Found");
    item4.put("title",       "Prescription Glasses");
    item4.put("category",    "Accessories");
    item4.put("color",       "Black");
    item4.put("location",    "Dewan Kolej Mawar");
    item4.put("date",        "May 17, 2026");
    item4.put("time",        "9:00 AM");
    item4.put("description", "Black frame prescription glasses in brown case.");
    item4.put("status",      "found");
    item4.put("image",       "https://images.unsplash.com/photo-1511499767150-a48a237f0083?auto=format&fit=crop&w=600&q=80");
    items.add(item4);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lost & Found Listing</title>
    
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/CSS/itemListing.css?v=1.3">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/CSS/navbarStyle.css?v=1.3">
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css?family=Roboto:400,500,700" rel="stylesheet">
</head>
<body>

    <jsp:include page="navbar.jsp" />

    <div class="container">
        
        <div class="top-controls">
            <div class="search-box">
                <i class="fa-solid fa-magnifying-glass search-icon"></i>
                <input type="text" id="searchInput" placeholder="Search item, user, or location...">
            </div>
            
            <div class="filter-group">
                <select class="filter-select" id="statusFilter">
                    <option value="all">All Items</option>
                    <option value="lost">Lost Items</option>
                    <option value="found">Found Items</option>
                </select>
                <button class="report-btn" id="reportBtn">
                    <i class="fa-solid fa-plus"></i> Create New Report
                </button>
            </div>
        </div>

        <div class="cards-grid" id="cardsGrid">
            <% for (Map<String, String> item : items) { %>
            <div class="card"
                 data-status="<%= item.get("status") %>"
                 data-title="<%= item.get("title").toLowerCase() %>"
                 data-name="<%= item.get("name").toLowerCase() %>"
                 data-location="<%= item.get("location").toLowerCase() %>"
                 data-description="<%= item.get("description").toLowerCase() %>">

                <div class="card-image">
                    <img src="<%= item.get("image") %>" alt="<%= item.get("title") %>">
                </div>

                <div class="card-content">
                    <div class="card-top">
                        <div class="user-info">
                            <h3><%= item.get("name") %></h3>
                            <p><%= item.get("date") %></p>
                        </div>
                        <span class="status <%= item.get("status") %>">
                            <i class="fa-solid <%= item.get("status").equals("lost") ? "fa-circle-question" : "fa-circle-check" %>"></i>
                            <%= item.get("status").toUpperCase() %>
                        </span>
                    </div>
                    <h2 class="item-title"><%= item.get("title") %></h2>
                    <p class="location"><i class="fa-solid fa-location-dot"></i> <%= item.get("location") %></p>
                    <p class="description"><%= item.get("description") %></p>
                    <div class="card-footer">
                        <button class="btn btn-details" data-id="<%= item.get("id") %>">
                            <i class="fa-solid fa-eye"></i> View Details
                        </button>
                    </div>
                </div>
            </div>
            <% } %>
        </div>

        <div class="empty-state" id="emptyState" style="display:none;">
            <i class="fa-solid fa-box-open" style="font-size: 48px; margin-bottom: 16px; color: #9ca3af;"></i>
            <h3>No Items Found</h3>
            <p>Try another keyword or filter.</p>
        </div>
    </div>

    <%-- Details Modal --%>
    <div class="modal" id="detailsModal">
        <div class="modal-content">
            <span class="close-btn" id="closeModalBtn">&times;</span>
            <div id="modalBody"></div>
        </div>
    </div>

    <script>
        var ITEMS = [
            <% for (int i = 0; i < items.size(); i++) {
                Map<String, String> it = items.get(i); %>
            {
                id:          "<%= it.get("id") %>",
                name:        "<%= it.get("name") %>",
                reportType:  "<%= it.get("reportType") %>",
                title:       "<%= it.get("title") %>",
                category:    "<%= it.get("category") %>",
                color:       "<%= it.get("color") %>",
                location:    "<%= it.get("location") %>",
                date:        "<%= it.get("date") %>",
                time:        "<%= it.get("time") %>",
                description: "<%= it.get("description") %>",
                status:      "<%= it.get("status") %>",
                image:       "<%= it.get("image") %>"
            }<%= i < items.size() - 1 ? "," : "" %>
            <% } %>
        ];

        document.addEventListener("DOMContentLoaded", function () {

            var searchInput  = document.getElementById("searchInput");
            var statusFilter = document.getElementById("statusFilter");
            var cardsGrid    = document.getElementById("cardsGrid");
            var emptyState   = document.getElementById("emptyState");
            var modal        = document.getElementById("detailsModal");

            function filterCards() {
                var search  = searchInput.value.toLowerCase().trim();
                var status  = statusFilter.value;
                var cards   = cardsGrid.querySelectorAll(".card");
                var visible = 0;

                cards.forEach(function (card) {
                    var matchesStatus =
                        status === "all" || card.dataset.status === status;

                    var matchesSearch =
                        !search ||
                        card.dataset.title.includes(search)       ||
                        card.dataset.name.includes(search)        ||
                        card.dataset.location.includes(search)    ||
                        card.dataset.description.includes(search);

                    var show = matchesStatus && matchesSearch;
                    card.style.display = show ? "" : "none";
                    if (show) visible++;
                });

                emptyState.style.display = visible === 0 ? "block" : "none";
            }

            function openModal(id) {
                var item = ITEMS.find(function (x) { return x.id === id; });
                if (!item) return;

                var statusIcon = item.status === 'lost' ? 'fa-circle-question' : 'fa-circle-check';

                document.getElementById("modalBody").innerHTML =
                    '<img src="' + item.image + '" class="modal-image" alt="' + item.title + '" onerror="this.style.display=\'none\'">' +
                    '<div class="modal-details">' +
                        '<h2>' + item.title + '</h2>' +
                        '<div class="detail-row">' +
                            '<div class="detail-label"><i class="fa-solid fa-user icon-fixed"></i> Reported By</div>' +
                            '<div class="detail-value">' + item.name + '</div>' +
                        '</div>' +
                        '<div class="detail-row">' +
                            '<div class="detail-label"><i class="fa-solid ' + statusIcon + ' icon-fixed"></i> Report Type</div>' +
                            '<div class="detail-value"><span class="badge badge-' + item.status + '">' + item.reportType.toUpperCase() + '</span></div>' +
                        '</div>' +
                        '<div class="detail-row">' +
                            '<div class="detail-label"><i class="fa-solid fa-tags icon-fixed"></i> Category</div>' +
                            '<div class="detail-value">' + item.category + '</div>' +
                        '</div>' +
                        '<div class="detail-row">' +
                            '<div class="detail-label"><i class="fa-solid fa-palette icon-fixed"></i> Color</div>' +
                            '<div class="detail-value">' + item.color + '</div>' +
                        '</div>' +
                        '<div class="detail-row">' +
                            '<div class="detail-label"><i class="fa-solid fa-location-dot icon-fixed"></i> Location</div>' +
                            '<div class="detail-value">' + item.location + '</div>' +
                        '</div>' +
                        '<div class="detail-row">' +
                            '<div class="detail-label"><i class="fa-solid fa-calendar-days icon-fixed"></i> Date</div>' +
                            '<div class="detail-value">' + item.date + '</div>' +
                        '</div>' +
                        '<div class="detail-row">' +
                            '<div class="detail-label"><i class="fa-solid fa-clock icon-fixed"></i> Time</div>' +
                            '<div class="detail-value">' + item.time + '</div>' +
                        '</div>' +
                        '<div class="detail-row">' +
                            '<div class="detail-label"><i class="fa-solid fa-align-left icon-fixed"></i> Description</div>' +
                            '<div class="detail-value">' + item.description + '</div>' +
                        '</div>' +
                    '</div>';

                modal.style.display = "flex";
            }

            function closeModal() {
                modal.style.display = "none";
            }

            searchInput.addEventListener("input", filterCards);
            statusFilter.addEventListener("change", filterCards);

            document.getElementById("reportBtn").addEventListener("click", function () {
                window.location.href = "addNewForm.jsp";
            });

            cardsGrid.addEventListener("click", function (e) {
                var btn = e.target.closest(".btn-details");
                if (btn) {
                    openModal(btn.getAttribute("data-id"));
                }
            });

            document.getElementById("closeModalBtn").addEventListener("click", closeModal);

            window.addEventListener("click", function (e) {
                if (e.target === modal) closeModal();
            });
        });
    </script>
</body>
</html>