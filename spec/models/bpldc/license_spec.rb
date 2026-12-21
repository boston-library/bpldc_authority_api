# frozen_string_literal: true

RSpec.describe Bpldc::License, type: :model do
  subject { create(:bpldc_license) }

  describe 'database' do
    it { is_expected.to have_db_column(:label).of_type(:string).with_options(null: false) }
    it { is_expected.to have_db_column(:uri).of_type(:string) }
  end

  describe 'validations' do
    it { is_expected.to validate_presence_of(:label) }
    it { is_expected.to validate_uniqueness_of(:uri).scoped_to(:label).allow_nil }
  end
end
