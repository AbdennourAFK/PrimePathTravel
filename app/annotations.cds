using { primePathTravelSrv } from '../srv/service.cds';

annotate primePathTravelSrv.TripExtension with @UI.HeaderInfo: { TypeName: 'Trip Extension', TypeNamePlural: 'Trip Extensions' };
annotate primePathTravelSrv.TripExtension with {
  tripStatus @title: 'Trip Status';
  approvalNotes @title: 'Approval Notes';
  approvedBy @title: 'Approved By';
  approvedAt @title: 'Approved At';
  internalPriority @title: 'Internal Priority';
  budgetCode @title: 'Budget Code';
  tripID @title: 'Trip ID'
};

annotate primePathTravelSrv.TripExtension with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: tripStatus },
 { $Type: 'UI.DataField', Value: approvalNotes },
 { $Type: 'UI.DataField', Value: approvedBy },
 { $Type: 'UI.DataField', Value: approvedAt },
 { $Type: 'UI.DataField', Value: internalPriority },
 { $Type: 'UI.DataField', Value: budgetCode },
 { $Type: 'UI.DataField', Value: tripID }
];

annotate primePathTravelSrv.TripExtension with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: tripStatus },
 { $Type: 'UI.DataField', Value: approvalNotes },
 { $Type: 'UI.DataField', Value: approvedBy },
 { $Type: 'UI.DataField', Value: approvedAt },
 { $Type: 'UI.DataField', Value: internalPriority },
 { $Type: 'UI.DataField', Value: budgetCode },
 { $Type: 'UI.DataField', Value: tripID }
  ]
};

annotate primePathTravelSrv.TripExtension with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

