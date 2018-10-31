require 'spec_helper'
describe 'hdp' do
  context 'with default values for all parameters' do
    it { should contain_class('hdp') }
  end
end
