<%-- 
    Document   : addNewForm
    Created on : May 24, 2026, 9:38:54 PM
    Author     : nurai
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Lost Item</title>
    
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/CSS/addNewFormStyle.css?v=1.3">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css?family=Roboto:400,500,700" rel="stylesheet">
</head>

<body>

    <div class="form-container">

        <div class="form-header">
            <h1>Create New Report</h1>
            <p>Fill in the details of the item below</p>
        </div>

        <form id="lostItemForm">
            
            <div class="form-group full-width">
                <label>Report Type</label>
                <div class="radio-group">
                    <label class="radio-option">
                        <input type="radio" name="reportType" value="lost" required>
                        <span class="custom-radio-card">
                            <span class="radio-indicator"></span>
                            <span class="radio-label"> Lost Item</span>
                        </span>
                    </label>

                    <label class="radio-option">
                        <input type="radio" name="reportType" value="found">
                        <span class="custom-radio-card">
                            <span class="radio-indicator"></span>
                            <span class="radio-label"> Found Item</span>
                        </span>
                    </label>
                </div>
            </div>

            <div class="form-grid">
                
                <div class="form-group">
                    <label for="lostItemName">Item Name</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-tag"></i>  <input type="text" id="lostItemName" placeholder="Enter item name" required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="lostCategory">Category</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-layer-group"></i> <select id="lostCategory" required>
                            <option value="">Select Category</option>
                            <option>Electronics</option>
                            <option>Bag</option>
                            <option>Wallet</option>
                            <option>Keys</option>
                            <option>Documents</option>
                            <option>Accessories</option>
                            <option>Others</option>
                        </select>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="lostColor">Color</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-palette"></i> <input type="text" id="lostColor" placeholder="Enter color" required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="lostLocation">Location</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-location-dot"></i> <input type="text" id="lostLocation" placeholder="Enter location" required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="lostDate">Date</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-calendar-days"></i> <input type="date" id="lostDate" required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="lostTime">Time</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-clock"></i> <input type="time" id="lostTime" required>
                    </div>
                </div>
                
            </div>
            
            <div class="form-group full-width" style="margin-top: 24px;">
                <label for="lostDesc">Description</label>
                <div class="textarea-wrapper">
                    <i class="fa-solid fa-align-left"></i> <textarea id="lostDesc" rows="4" placeholder="Enter item description details..." required></textarea>
                </div>
            </div>

            <div class="form-group full-width">
                <label for="lostImage">Upload Image</label>
                <div class="input-wrapper file-wrapper">
                    <i class="fa-solid fa-image"></i> <input type="file" id="lostImage" accept="image/*">
                </div>
            </div>

            <div class="form-actions">
                <button type="button" class="cancel-btn" onclick="window.history.back();">
                    <i class="fa-solid fa-xmark"></i> Cancel
                </button>
                <button type="submit" class="submit-btn">
                    <i class="fa-solid fa-floppy-disk"></i> Submit Item
                </button>
            </div>

        </form>

    </div>

    <script>
        document.getElementById("lostItemForm").addEventListener("submit", function(e){
            e.preventDefault();
            alert("Lost Item Submitted Successfully!");
        });
    </script>

</body>
</html>