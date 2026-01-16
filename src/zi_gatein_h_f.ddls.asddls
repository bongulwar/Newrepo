@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'GateIn Header'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_GATEIN_H_F
  as select from ZI_GATEIN_H
  composition [0..*] of ZI_GATEIN_I_F
{
  key GateNo,
      Type,
      RefNo,
      InvNo,
      InvValue,
      Lifnr,
      Name1,
      Bukrs,
      Belnr,
      Gjahr,
      Rplant,
      Sid,
      Cdate,
      Ctime,
      Lastchangedat,
      Locallastchangedat,
      /* Associations */
      //      _gatein_file,
      ZI_GATEIN_I_F
}
