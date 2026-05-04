using { PrimePathTravel as my } from '../db/schema.cds';

@path: '/service/primePathTravel'
@requires: 'authenticated-user'
service primePathTravelSrv {
  @odata.draft.enabled
  entity TripExtension as projection on my.TripExtension;
}