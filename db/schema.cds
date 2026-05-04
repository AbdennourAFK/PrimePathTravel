namespace PrimePathTravel;
using { cuid } from '@sap/cds/common';

// Pas dit pad aan naar waar jouw TripPinService.cds/csn echt staat!
using { TripPinService as external } from '../srv/external/TripPinService'; 

entity TripExtension : cuid {
  tripID           : String;
  toTrip           : Association to external.Trips on toTrip.TripId = tripID;
  tripStatus       : String(20) enum { Draft; Pending; Approved; Rejected; } default 'Draft';
  internalPriority : String(10) enum { Low; Medium; High; } default 'Medium';
  approvalNotes    : String(500);
  approvedBy       : String(100);
  approvedAt       : Timestamp;
  budgetCode       : String(50);
}
