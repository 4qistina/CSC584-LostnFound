<%-- 
    Document   : adminManageReport
    Created on : May 28, 2026, 10:15:22 PM
    Author     : nurai
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>E-Lost | Admin Manage Reports</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
        
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/CSS/studentDashboardStyle.css?v=1.0">
        <link rel="stylesheet" type="text/css" href="../CSS/navbarStyle.css?v=1.2">
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/CSS/adminManageReportStyle.css?v=1.3">
        
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:opsz,wght@0,9..40,300;0,9..40,400;0,9..40,500;0,9..40,600;0,9..40,700;0,9..40,800&family=DM+Mono:wght@400;500&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        
        <style>
            /* Dynamic inline adaptation to reuse student style rules while adding the Admin "Reported By" column */
            @media(min-width: 993px) {
                .grid-table-header, 
                .grid-table-row {
                    grid-template-columns: 0.4fr 1fr 1.5fr 1.2fr 1.5fr 1.8fr 1.3fr 1.1fr 1fr !important;
                }
            }
        </style>
    </head>
    <body>
        
        <jsp:include page="/navbar.jsp" />

        <main class="main-content">

            <div class="dashboard-card" id="listView">
                <div class="card-title card-title-main">Master Report Registry (Admin)</div>

                <div class="filter-row">
                    <button class="filter-btn active" onclick="filterByTab(this, 'all')">All</button>
                    <button class="filter-btn btn-tab-lost" onclick="filterByTab(this, 'lost')">Lost</button>
                    <button class="filter-btn btn-tab-found" onclick="filterByTab(this, 'found')">Found</button>
                </div>

                <div class="search-container">
                    <input type="text" id="tableSearch" class="search-input" placeholder="Search system reports by item name or reporter ID..." onkeyup="searchTable()">
                    <button class="btn-clear" onclick="clearSearch()">Clear</button>
                </div>

                <div class="grid-table-wrapper">
                    <div class="grid-table-header">
                        <div>No.</div>
                        <div>Item ID</div>
                        <div>Item Name</div>
                        <div>Category</div>
                        <div>Reported By</div>
                        <div>Location</div>
                        <div>Date</div>
                        <div>Status</div>
                        <div>Action</div>
                    </div>
                    
                    <div id="reportItemContainer">
                        
                        <div class="grid-table-row report-item" data-type="lost" id="row-ITM-001">
                            <div class="grid-cell row-number">1</div>
                            <div class="grid-cell">ITM-001</div>
                            <div class="grid-cell item-name">Pink bottle</div>
                            <div class="grid-cell item-category">Personal Item</div>
                            <div class="grid-cell item-reporter" style="font-weight:600; color:#475569;">2024883122</div>
                            <div class="grid-cell item-location">Cafeteria, FSKM</div>
                            <div class="grid-cell item-date">20 May 2026</div>
                            <div class="grid-cell"><span class="badge badge-pending">PENDING</span></div>
                            <div class="grid-cell">
                                <button class="btn btn-primary" onclick="showDetail('ITM-001')">Manage </button>
                            </div>
                        </div>

                        <div class="grid-table-row report-item" data-type="lost" id="row-ITM-002">
                            <div class="grid-cell row-number">2</div>
                            <div class="grid-cell">ITM-002</div>
                            <div class="grid-cell item-name">Water Bottle</div>
                            <div class="grid-cell item-category">Personal Item</div>
                            <div class="grid-cell item-reporter" style="font-weight:600; color:#475569;">2024619281</div>
                            <div class="grid-cell item-location">Library PTAR Engineering</div>
                            <div class="grid-cell item-date">21 May 2026</div>
                            <div class="grid-cell"><span class="badge badge-approved">APPROVED</span></div>
                            <div class="grid-cell">
                                <button class="btn btn-primary" onclick="showDetail('ITM-002')">Manage</button>
                            </div>
                        </div>

                        <div class="grid-table-row report-item" data-type="found" id="row-ITM-005">
                            <div class="grid-cell row-number">3</div>
                            <div class="grid-cell">ITM-005</div>
                            <div class="grid-cell item-name">Black Wallet</div>
                            <div class="grid-cell item-category">Accessories</div>
                            <div class="grid-cell item-reporter" style="font-weight:600; color:#475569;">2023441209</div>
                            <div class="grid-cell item-location">Surau Lelaki, FSKM</div>
                            <div class="grid-cell item-date">22 May 2026</div>
                            <div class="grid-cell"><span class="badge badge-approved">APPROVED</span></div>
                            <div class="grid-cell">
                                <button class="btn btn-primary" onclick="showDetail('ITM-005')">Manage</button>
                            </div>
                        </div>

                        <div class="grid-table-row report-item" data-type="lost" id="row-ITM-006">
                            <div class="grid-cell row-number">4</div>
                            <div class="grid-cell">ITM-006</div>
                            <div class="grid-cell item-name">Laptop Charger</div>
                            <div class="grid-cell item-category">Electronics</div>
                            <div class="grid-cell item-reporter" style="font-weight:600; color:#475569;">2024991823</div>
                            <div class="grid-cell item-location">IS Lab, FSKM</div>
                            <div class="grid-cell item-date">26 May 2026</div>
                            <div class="grid-cell"><span class="badge badge-rejected">REJECTED</span></div>
                            <div class="grid-cell">
                                <button class="btn btn-primary" onclick="showDetail('ITM-006')">Manage</button>
                            </div>
                        </div>

                    </div>
                </div>
            </div>

            <div class="dashboard-card" id="viewMode" style="display:none;">
                <div class="card-title"><i class="fas fa-shield-alt"></i> Executive Record Audit: <span id="detailItemId"></span></div>

                <div class="flex-action-container">
                    <div class="detail-row">
                        <div class="detail-label">Item ID</div>
                        <div class="detail-value" id="viewItemId"></div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Student Reporter ID</div>
                        <div class="detail-value" id="viewReporterId" style="font-weight: 700; color: #1e3a5f;"></div>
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
                        <div class="detail-label">Date Submitted</div>
                        <div class="detail-value" id="viewDate"></div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Time Submitted</div>
                        <div class="detail-value" id="viewTime"></div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Claim Status Management</div>
                        <div class="detail-value"><span class="badge" id="viewClaimStatus"></span></div>
                    </div>
                    <div class="detail-row" id="viewClaimNameRow" style="display: none;">
                        <div class="detail-label">Claimed By</div>
                        <div class="detail-value" id="viewClaimName" style="font-weight: 700; color: #059669;"></div>
                    </div>
                </div>

                <div class="flex-btn-group">
                    <button class="btn btn-primary" onclick="showEdit()"><i class="fas fa-gavel"></i> Edit Report</button>
                    <button class="btn btn-danger" onclick="confirmDelete()"><i class="fas fa-trash-alt"></i> Delete Report</button>
                    <button class="btn btn-secondary" onclick="backToList()"><i class="fas fa-arrow-left"></i> Back to List</button>
                </div>
            </div>

            <div class="dashboard-card" id="editMode" style="display:none;">
                <div class="card-title"><i class="fas fa-gavel"></i> Administrative Status Moderation — <span id="editItemIdLabel"></span></div>

                <div class="form-group" style="background: #f8fafc; border: 1px solid #e2e8f0; padding: 20px; border-radius: 12px; margin-bottom: 20px;">
                    <label style="color: #1e3a5f; font-size: 13px;">Modify Item Claim Status</label>
                    <select id="editClaimStatus" style="width: 100%; margin-top: 8px; border: 2px solid #2b4c7e; background: #fff;" onchange="toggleClaimNameInput()">
                        <option value="pending">Pending</option>
                        <option value="approved">Approved</option>
                        <option value="collected">Collected</option>
                        <option value="rejected">Rejected</option>
                    </select>
                    <p style="margin-top: 8px; font-size: 13px; color: #64748b; font-style: italic;">
                        Changing this parameter updates the student's dashboard interface and inventory statuses globally.
                    </p>
                    
                    <div class="form-group" id="claimNameGroup" style="display: none; background: #f0fdf4; border: 1px solid #bbf7d0; padding: 15px; border-radius: 12px; margin-top: 15px;">
                        <label style="color: #166534; font-size: 12px; font-weight: 700;">Claimer Name</label>
                        <input type="text" id="editClaimName" placeholder="Enter full name of student who collected the item...">
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Item Name Override</label>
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
                        <label>Report Classification Type</label>
                        <select id="editType">
                            <option value="lost">Lost</option>
                            <option value="found">Found</option>
                        </select>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Location Area</label>
                        <input type="text" id="editLocation">
                    </div>
                    <div class="form-group">
                        <label>Date Registry</label>
                        <input type="date" id="editDate">
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Time Registry</label>
                        <input type="time" id="editTime">
                    </div>
                </div>

                <div class="form-group">
                    <label>Description Details</label>
                    <textarea id="editDesc"></textarea>
                </div>

                <div class="flex-btn-group">
                    <button class="btn btn-success" onclick="saveEdit()"><i class="fas fa-save"></i> Commit Changes</button>
                    <button class="btn btn-secondary" onclick="cancelEdit()">Cancel</button>
                </div>
            </div>

            <div class="dashboard-card" id="deleteConfirm" style="display:none;">
                <div class="card-title"><i class="fas fa-exclamation-triangle"></i> Delete Report</div>
                <p>Are you completely sure you want to drop this report? This data deletion cannot be reverted.</p>
                <div class="flex-btn-group">
                    <button class="btn btn-danger" onclick="doDelete()">Yes, Delete Report</button>
                    <button class="btn btn-secondary" onclick="document.getElementById('deleteConfirm').style.display='none'">Cancel</button>
                </div>
            </div>

            <div class="dashboard-card" id="successMsg" style="display:none;">
                <div class="success-content-wrapper">
                    <i class="fas fa-check-circle"></i>
                    <p id="successText"></p>
                    <button class="btn btn-primary" onclick="backToList()">Return to List</button>
                </div>
            </div>
        </main>

        <script>
            var reportData = {
                'ITM-001': {
                    name: 'Pink bottle', category: 'Personal Item', reporter: '2024883122', color: 'Pink',
                    type: 'lost', desc: 'Pink bottle with purple rope',
                    location: 'Cafeteria, FSKM', date: '2026-05-20',
                    time: '10:30', claimStatus: 'pending', claimName: ''
                },
                'ITM-002': {
                    name: 'Water Bottle', category: 'Personal Item', reporter: '2024619281', color: 'Blue',
                    type: 'lost', desc: 'Clear water bottle',
                    location: 'Library PTAR Engineering', date: '2026-05-21',
                    time: '14:15', claimStatus: 'approved', claimName: ''
                },
                'ITM-005': {
                    name: 'Black Wallet', category: 'Accessories', reporter: '2023441209', color: 'Black',
                    type: 'found', desc: 'Black leather wallet found near the surau',
                    location: 'Surau Lelaki, FSKM', date: '2026-05-22',
                    time: '13:00', claimStatus: 'approved', claimName: ''
                },
                'ITM-006': {
                    name: 'Laptop Charger', category: 'Electronics', reporter: '2024991823', color: 'Black',
                    type: 'lost', desc: 'Black laptop charger',
                    location: 'IS Lab, FSKM', date: '2026-05-26',
                    time: '11:45', claimStatus: 'rejected', claimName: ''
                }
            };

            var currentItemId = null;
            var activeTab = 'all';

            (function () {
                var role = sessionStorage.getItem('elost_role');
                if (role && role !== 'admin') {
                    window.location.href = '../index.html';
                    return;
                }
                var u = sessionStorage.getItem('elost_username');
                if (u) {
                    var navUser = document.getElementById('navUsername');
                    if(navUser) navUser.textContent = 'Admin (' + u + ')';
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
                    var reporterText = row.querySelector('.item-reporter').textContent.toLowerCase();
                    var belongsToTab = (activeTab === 'all' || row.getAttribute('data-type') === activeTab);
                    var matchesSearch = nameText.includes(filter) || reporterText.includes(filter);

                    if (belongsToTab && matchesSearch) {
                        row.classList.remove('hidden');
                        row.style.display = 'grid';
                        row.querySelector('.row-number').textContent = visibleCount;
                        visibleCount++;
                    } else {
                        row.classList.add('hidden');
                        row.style.display = 'none';
                    }
                });
            }

            function clearSearch() {
                document.getElementById('tableSearch').value = '';
                searchTable();
            }

            function toggleClaimNameInput() {
                var status = document.getElementById('editClaimStatus').value;
                var nameGroup = document.getElementById('claimNameGroup');
                var nameInput = document.getElementById('editClaimName');
                
                if (status === 'collected') {
                    nameGroup.style.display = 'block';
                } else {
                    nameGroup.style.display = 'none';
                    nameInput.value = ''; 
                }
            }

            function showDetail(itemId) {
                currentItemId = itemId;
                var d = reportData[itemId];
                if (!d) return;

                document.getElementById('detailItemId').textContent = itemId;
                document.getElementById('viewItemId').textContent= itemId;
                document.getElementById('viewReporterId').textContent = d.reporter;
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

                // Handle reading out dynamic claimant details inside audit window card layout blocks
                var viewClaimRow = document.getElementById('viewClaimNameRow');
                if (d.claimStatus === 'collected' && d.claimName) {
                    document.getElementById('viewClaimName').textContent = d.claimName;
                    viewClaimRow.style.display = 'flex';
                } else {
                    viewClaimRow.style.display = 'none';
                }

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
                setSelectValue('editClaimStatus', d.claimStatus);

                // Initialize claim name field elements safely
                document.getElementById('editClaimName').value = d.claimName || '';
                toggleClaimNameInput();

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
                var statusValue = document.getElementById('editClaimStatus').value;
                var claimNameValue = document.getElementById('editClaimName').value.trim();

                // Simple validation guard block rules
                if (statusValue === 'collected' && claimNameValue === '') {
                    alert('Please enter a Claimant Name for items marked as Collected.');
                    return;
                }

                d.name= document.getElementById('editItemName').value;
                d.category= document.getElementById('editCategory').value;
                d.color= document.getElementById('editItemColor').value;
                d.type= document.getElementById('editType').value;
                d.location= document.getElementById('editLocation').value;
                d.date= document.getElementById('editDate').value;
                d.time= document.getElementById('editTime').value;
                d.desc= document.getElementById('editDesc').value;
                d.claimStatus = statusValue;
                d.claimName = (statusValue === 'collected') ? claimNameValue : '';

                var elementRow = document.getElementById('row-' + currentItemId);
                if (elementRow) {
                    elementRow.setAttribute('data-type', d.type);
                    elementRow.querySelector('.item-name').textContent = d.name;
                    elementRow.querySelector('.item-category').textContent = d.category;
                    elementRow.querySelector('.item-location').textContent = d.location;
                    
                    var dt = new Date(d.date);
                    var formattedDate = dt.toLocaleDateString('en-GB', { day: 'numeric', month: 'long', year: 'numeric' });
                    elementRow.querySelector('.item-date').textContent = formattedDate;

                    var listStatusBadge = elementRow.querySelector('.badge');
                    if (listStatusBadge) {
                        listStatusBadge.textContent = d.claimStatus.toUpperCase();
                        listStatusBadge.className = 'badge badge-' + d.claimStatus;
                    }
                }

                document.getElementById('editMode').style.display  ='none';
                document.getElementById('successMsg').style.display ='block';
                var t = document.getElementById('successText');
                t.textContent ='Data modified successfully!';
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
                t.textContent = 'Report record permanently dropped from registry tracking.';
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