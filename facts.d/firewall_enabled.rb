Facter.add("firewall_enabled") do
  setcode do
    (Facter::Core::Execution.execute("systemctl -l | grep firewalld | wc -l") == "1").to_s
  end
end
