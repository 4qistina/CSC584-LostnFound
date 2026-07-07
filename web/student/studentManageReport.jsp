<%-- 
    Document   : studentManageReport
    Created on : May 27, 2026, 9:18:49 PM
    Author     : nurai
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>E-Lost | Manage My Report</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
        
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/CSS/studentDashboardStyle.css?v=1.0">
        <link rel="stylesheet" type="text/css" href="../CSS/navbarStyle.css?v=1.2">
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/CSS/studentManageReportStyle.css?v=1.0">
        
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:opsz,wght@0,9..40,300;0,9..40,400;0,9..40,500;0,9..40,600;0,9..40,700;0,9..40,800&family=DM+Mono:wght@400;500&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    </head>
    <body>
        
        <jsp:include page="/navbar.jsp" />

        <main class="main-content">

            <div class="dashboard-card" id="listView">
                <div class="card-title card-title-main">All Item Reports</div>

                <div class="filter-row">
                    <button class="filter-btn active" onclick="filterByTab(this, 'all')">All</button>
                    <button class="filter-btn btn-tab-lost" onclick="filterByTab(this, 'lost')">Lost</button>
                    <button class="filter-btn btn-tab-found" onclick="filterByTab(this, 'found')">Found</button>
                </div>

                <div class="search-container">
                    <input type="text" id="tableSearch" class="search-input" placeholder="Search reports by item name..." onkeyup="searchTable()">
                    <button class="btn-clear" onclick="clearSearch()">Clear</button>
                </div>

                <div class="grid-table-wrapper">
                    <div class="grid-table-header">
                        <div>No.</div>
                        <div>Item ID</div>
                        <div>Item Name</div>
                        <div>Category</div>
                        <div>Location</div>
                        <div>Date</div>
                        <div>Claim Status</div>
                        <div>Action</div>
                    </div>
                    
                    <div id="reportItemContainer">
                        
                        <div class="grid-table-row report-item" data-type="lost" id="row-ITM-001">
                            <div class="grid-cell row-number">1</div>
                            <div class="grid-cell">ITM-001</div>
                            <div class="grid-cell item-name">Pink bottle</div>
                            <div class="grid-cell">Personal Item</div>
                            <div class="grid-cell item-location">Cafeteria, FSKM</div>
                            <div class="grid-cell">20 May 2026</div>
                            <div class="grid-cell"><span class="badge badge-pending">PENDING</span></div>
                            <div class="grid-cell">
                                <button class="btn btn-primary" onclick="showDetail('ITM-001')">Manage</button>
                            </div>
                        </div>

                        <div class="grid-table-row report-item" data-type="lost" id="row-ITM-002">
                            <div class="grid-cell row-number">2</div>
                            <div class="grid-cell">ITM-002</div>
                            <div class="grid-cell item-name">Water Bottle</div>
                            <div class="grid-cell">Personal Item</div>
                            <div class="grid-cell item-location">Library PTAR Engineering</div>
                            <div class="grid-cell">21 May 2026</div>
                            <div class="grid-cell"><span class="badge badge-approved">APPROVED</span></div>
                            <div class="grid-cell">
                                <button class="btn btn-primary" onclick="showDetail('ITM-002')">Manage</button>
                            </div>
                        </div>

                        <div class="grid-table-row report-item" data-type="found" id="row-ITM-005">
                            <div class="grid-cell row-number">3</div>
                            <div class="grid-cell">ITM-005</div>
                            <div class="grid-cell item-name">Black Wallet</div>
                            <div class="grid-cell">Accessories</div>
                            <div class="grid-cell item-location">Surau Lelaki, FSKM</div>
                            <div class="grid-cell">22 May 2026</div>
                            <div class="grid-cell"><span class="badge badge-approved">APPROVED</span></div>
                            <div class="grid-cell">
                                <button class="btn btn-primary" onclick="showDetail('ITM-005')">Manage</button>
                            </div>
                        </div>

                        <div class="grid-table-row report-item" data-type="lost" id="row-ITM-006">
                            <div class="grid-cell row-number">4</div>
                            <div class="grid-cell">ITM-006</div>
                            <div class="grid-cell item-name">Laptop Charger</div>
                            <div class="grid-cell">Electronics</div>
                            <div class="grid-cell item-location">IS Lab, FSKM</div>
                            <div class="grid-cell">26 May 2026</div>
                            <div class="grid-cell"><span class="badge badge-rejected">REJECTED</span></div>
                            <div class="grid-cell">
                                <button class="btn btn-primary" onclick="showDetail('ITM-006')">Manage</button>
                            </div>
                        </div>

                    </div>
                </div>
            </div>

            <div class="dashboard-card" id="viewMode" style="display:none;">
                <div class="card-title"><i class="fas fa-info-circle"></i> Item Report Details: <span id="detailItemId"></span></div>

                <div class="flex-action-container">
                    <div class="detail-row">
                        <div class="detail-label">Item ID</div>
                        <div class="detail-value" id="viewItemId"></div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Item Name</div>
                        <div class="detail-value" id="viewItemName"></div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Category</div>
                        <div class="detail-value" id="viewCategory"></div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Item Color</div>
                        <div class="detail-value" id="viewItemColor"></div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Type</div>
                        <div class="detail-value"><span class="badge" id="viewType"></span></div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Description</div>
                        <div class="detail-value" id="viewDesc"></div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Location</div>
                        <div class="detail-value" id="viewLocation"></div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Date</div>
                        <div class="detail-value" id="viewDate"></div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Time</div>
                        <div class="detail-value" id="viewTime"></div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Claim Status</div>
                        <div class="detail-value"><span class="badge" id="viewClaimStatus"></span></div>
                    </div>
                </div>

                <div class="flex-btn-group">
                    <button class="btn btn-primary" onclick="showEdit()"><i class="fas fa-edit"></i> Edit Report</button>
                    <button class="btn btn-danger" onclick="confirmDelete()"><i class="fas fa-trash-alt"></i> Delete Report</button>
                    <button class="btn btn-secondary" onclick="backToList()"><i class="fas fa-arrow-left"></i> Back to List</button>
                </div>
            </div>

            <div class="dashboard-card" id="editMode" style="display:none;">
                <div class="card-title"><i class="fas fa-edit"></i> Edit Item Report — <span id="editItemIdLabel"></span></div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Item Name</label>
                        <input type="text" id="editItemName">
                    </div>
                    <div class="form-group">
                        <label>Category</label>
                        <select id="editCategory">
                            <option>Accessories</option>
                            <option>Documents</option>
                            <option>Electronics</option>
                            <option>Personal Item</option>
                            <option>Others</option>
                        </select>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Item Color</label>
                        <input type="text" id="editItemColor">
                    </div>
                    <div class="form-group">
                        <label>Report Type</label>
                        <select id="editType">
                            <option value="lost">Lost</option>
                            <option value="found">Found</option>
                        </select>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Location</label>
                        <input type="text" id="editLocation">
                    </div>
                    <div class="form-group">
                        <label>Date</label>
                        <input type="date" id="editDate">
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Time</label>
                        <input type="time" id="editTime">
                    </div>
                </div>

                <div class="form-group">
                    <label>Description</label>
                    <textarea id="editDesc"></textarea>
                </div>

                <div class="flex-btn-group">
                    <button class="btn btn-success" onclick="saveEdit()"><i class="fas fa-save"></i> Save Changes</button>
                    <button class="btn btn-secondary" onclick="cancelEdit()">Cancel</button>
                </div>
            </div>

            <div class="dashboard-card banner-card-delete" id="deleteConfirm" style="display:none;">
                <div class="card-title"><i class="fas fa-exclamation-triangle"></i> Confirm Delete</div>
                <p>Are you absolutely sure you want to completely remove this report? This operational change cannot be undone.</p>
                <div class="flex-btn-group">
                    <button class="btn btn-danger" onclick="doDelete()">Yes, Delete</button>
                    <button class="btn btn-secondary" onclick="document.getElementById('deleteConfirm').style.display='none'">Cancel</button>
                </div>
            </div>

            <div class="dashboard-card banner-card-success" id="successMsg" style="display:none;">
                <div class="success-content-wrapper">
                    <i class="fas fa-check-circle"></i>
                    <p id="successText"></p>
                    <button class="btn btn-primary" onclick="backToList()">Back to My Reports</button>
                </div>
            </div>
        </main>

        <script>
            var reportData = {
                'ITM-001': {
                    name: 'Pink bottle', category: 'Personal Item', color: 'Pink',
                    type: 'lost', desc: 'Pink bottle with purple rope',
                    location: 'Cafeteria, FSKM', date: '2026-05-20',
                    time: '10:30', claimStatus: 'pending'
                },
                'ITM-002': {
                    name: 'Water Bottle', category: 'Personal Item', color: 'Blue',
                    type: 'lost', desc: 'Clear water bottle',
                    location: 'Library PTAR Engineering', date: '2026-05-21',
                    time: '14:15', claimStatus: 'approved'
                },
                'ITM-005': {
                    name: 'Black Wallet', category: 'Accessories', color: 'Black',
                    type: 'found', desc: 'Black leather wallet found near the surau',
                    location: 'Surau Lelaki, FSKM', date: '2026-05-22',
                    time: '13:00', claimStatus: 'approved'
                },
                'ITM-006': {
                    name: 'Laptop Charger', category: 'Electronics', color: 'Black',
                    type: 'lost', desc: 'Black laptop charger',
                    location: 'IS Lab, FSKM', date: '2026-05-26',
                    time: '11:45', claimStatus: 'rejected'
                }
            };

            var currentItemId = null;
            var activeTab = 'all';

            (function () {
                var role = sessionStorage.getItem('elost_role');
                if (role && role !== 'student') {
                    window.location.href = '../index.html';
                    return;
                }
                var u = sessionStorage.getItem('elost_username');
                var n = sessionStorage.getItem('elost_studentName');
                if (u) {
                    var navUser = document.getElementById('navUsername');
                    if(navUser) navUser.textContent = n ? n + ' (' + u + ')' : '(' + u + ')';
                }

                var targetId = sessionStorage.getItem('elost_manageItemId');
                if (targetId) {
                    sessionStorage.removeItem('elost_manageItemId'); 
                    showDetail(targetId);
                }
                
                document.getElementById('tableSearch').value = "";
                searchTable();
            })();

            function filterByTab(buttonEl, type) {
                document.querySelectorAll('.filter-btn').forEach(btn => btn.classList.remove('active'));
                buttonEl.classList.add('active');
                activeTab = type;
                searchTable();
            }

            function searchTable() {
                var input = document.getElementById('tableSearch');
                var filter = input.value.toLowerCase();
                var rows = document.querySelectorAll('#reportItemContainer .report-item');
                var visibleCount = 1;

                rows.forEach(function(row) {
                    var nameText = row.querySelector('.item-name').textContent.toLowerCase();
                    var belongsToTab = (activeTab === 'all' || row.getAttribute('data-type') === activeTab);
                    var matchesSearch = nameText.includes(filter);

                    if (belongsToTab && matchesSearch) {
                        row.classList.remove('hidden');
                        row.querySelector('.row-number').textContent = visibleCount;
                        visibleCount++;
                    } else {
                        row.classList.add('hidden');
                    }
                });
            }

            function clearSearch() {
                document.getElementById('tableSearch').value = '';
                searchTable();
            }

            function showDetail(itemId) {
                currentItemId = itemId;
                var d = reportData[itemId];
                if (!d) return;

                document.getElementById('detailItemId').textContent = itemId;
                document.getElementById('viewItemId').textContent= itemId;
                document.getElementById('viewItemName').textContent= d.name;
                document.getElementById('viewCategory').textContent = d.category;
                document.getElementById('viewItemColor').textContent = d.color;
                document.getElementById('viewDesc').textContent = d.desc;
                document.getElementById('viewLocation').textContent = d.location;
                document.getElementById('viewTime').textContent=d.time;

                var dt = new Date(d.date);
                document.getElementById('viewDate').textContent = dt.toLocaleDateString('en-GB', { day: 'numeric', month: 'long', year: 'numeric' });

                var typeBadge = document.getElementById('viewType');
                typeBadge.textContent = d.type.charAt(0).toUpperCase() + d.type.slice(1);
                typeBadge.className   = 'badge badge-' + d.type;

                var claimBadge = document.getElementById('viewClaimStatus');
                claimBadge.textContent = d.claimStatus.charAt(0).toUpperCase() + d.claimStatus.slice(1);
                claimBadge.className   = 'badge badge-' + d.claimStatus;

                document.getElementById('listView').style.display ='none';
                document.getElementById('viewMode').style.display ='block';
            }

            function showEdit() {
                var d = reportData[currentItemId];
                document.getElementById('editItemIdLabel').textContent = currentItemId;
                document.getElementById('editItemName').value= d.name;
                document.getElementById('editItemColor').value = d.color;
                document.getElementById('editLocation').value = d.location;
                document.getElementById('editDate').value = d.date;
                document.getElementById('editTime').value = d.time;
                document.getElementById('editDesc').value = d.desc;
                setSelectValue('editCategory', d.category);
                setSelectValue('editType', d.type);

                document.getElementById('viewMode').style.display ='none';
                document.getElementById('editMode').style.display ='block';
            }

            function setSelectValue(selectId, val) {
                var sel = document.getElementById(selectId);
                for (var i = 0; i < sel.options.length; i++) {
                    if (sel.options[i].value === val || sel.options[i].text === val) {
                        sel.selectedIndex = i; break;
                    }
                }
            }

            function cancelEdit() {
                document.getElementById('editMode').style.display ='none';
                document.getElementById('viewMode').style.display ='block';
            }

            function saveEdit() {
                var d = reportData[currentItemId];
                d.name= document.getElementById('editItemName').value;
                d.category= document.getElementById('editCategory').value;
                d.color= document.getElementById('editItemColor').value;
                d.type= document.getElementById('editType').value;
                d.location= document.getElementById('editLocation').value;
                d.date= document.getElementById('editDate').value;
                d.time= document.getElementById('editTime').value;
                d.desc= document.getElementById('editDesc').value;

                var elementRow = document.getElementById('row-' + currentItemId);
                if (elementRow) {
                    elementRow.setAttribute('data-type', d.type);
                    elementRow.querySelector('.item-name').textContent = d.name;
                    elementRow.querySelector('.item-location').textContent = d.location;
                }

                document.getElementById('editMode').style.display  ='none';
                document.getElementById('successMsg').style.display ='block';
                var t = document.getElementById('successText');
                t.textContent ='Item report updated successfully!';
                t.style.color ='#059669';
            }

            function confirmDelete() {
                document.getElementById('deleteConfirm').style.display = 'block';
                document.getElementById('deleteConfirm').scrollIntoView({ behavior: 'smooth' });
            }

            function doDelete() {
                var elementRow = document.getElementById('row-' + currentItemId);
                if (elementRow) elementRow.remove();
                
                delete reportData[currentItemId];

                document.getElementById('viewMode').style.display ='none';
                document.getElementById('deleteConfirm').style.display ='none';
                document.getElementById('successMsg').style.display ='block';
                var t = document.getElementById('successText');
                t.textContent = 'Item report deleted successfully.';
                t.style.color = '#dc2626';
            }

            function backToList() {
                document.getElementById('viewMode').style.display ='none';
                document.getElementById('editMode').style.display ='none';
                document.getElementById('deleteConfirm').style.display ='none';
                document.getElementById('successMsg').style.display ='none';
                document.getElementById('listView').style.display ='block';
                currentItemId = null;
                searchTable();
            }
        </script>
    </body>
</html>