namespace PrimePathTravel;
using { cuid } from '@sap/cds/common';

entity TripExtension : cuid {
  tripStatus: String(20);
  approvalNotes: String(500);
  approvedBy: String(100);
  approvedAt: Timestamp;
  internalPriority: String(10);
  budgetCode: String(50);
}

