# frozen_string_literal: true

class AddIndexesAndNullConstraintsToAuthoritiesAndNomenclatures < ActiveRecord::Migration[8.1]
  def change
    change_column_null :bpldc_authorities, :name, false
    add_index :bpldc_licenses, [:label, :uri], unique: true, where: 'uri IS NOT NULL', name: 'index_bpldc_licensese_on_label_and_uri_not_null'
    add_index :bpldc_rights_statements, [:label, :uri], unique: true, where: 'uri IS NOT NULL', name: 'index_bpldc_rights_statements_on_label_and_uri_not_null'
  end
end
