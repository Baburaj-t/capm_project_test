const cds = require('@sap/cds');
 
module.exports = cds.service.impl(async function () {
    /* connect to data service */
  const external = await cds.connect.to('data');
  const db = await cds.connect.to('db');
 
  /* get entities declared in local  */
  const { customer } = this.entities;
 
  this.on('READ', customer, req => {
 
    return external.tx(req).run(req.query);
  });
 });