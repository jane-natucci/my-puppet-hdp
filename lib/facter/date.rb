Facter.add("current_date") do
  setcode do
    Facter::Core::Execution.execute('date')
  end
end
