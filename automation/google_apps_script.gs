function sendPerformanceReport() {

  const sheet = SpreadsheetApp
    .getActiveSpreadsheet()
    .getSheetByName("City_Performance");

  const data = sheet.getDataRange().getValues();

  let report = "Logistics Performance Report\n\n";
  let alerts = "";

  for (let i = 1; i < data.length; i++) {

    const city = data[i][0];
    const totalShipments = data[i][1];
    const deliveryRate = data[i][6] * 100;
    const rtoRate = data[i][7] * 100;

    report += city + "\n";
    report += "Total Shipments: " + totalShipments + "\n";
    report += "Delivery Success: " + deliveryRate.toFixed(2) + "%\n";
    report += "RTO Rate: " + rtoRate.toFixed(2) + "%\n\n";

    if (deliveryRate < 85) {
      alerts += city + ": Delivery performance below target.\n";
    }
  }

  report += "Performance Alerts:\n";
  report += alerts || "No performance issues detected.";

  MailApp.sendEmail({
    to: "anjalisonavane10@gmail.com",
    subject: "Logistics Performance Report",
    body: report
  });
}