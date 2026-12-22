// Helper functions that the component templates share
local kap = import 'lib/kapitan.libjsonnet';
local inv = kap.inventory();

// The hiera parameters for the component
local params = inv.parameters.cert_manager;

// namespacedName decodes a namespaced name into a namespace and name
local namespacedName(string) = {
  local namespaced = std.splitLimit(string, '/', 1),
  namespace: if std.length(namespaced) > 1 then namespaced[0] else params.namespace,
  name: if std.length(namespaced) > 1 then namespaced[1] else namespaced[0],
};

// issuerNamespace gives the namespace of an entry in parameter issuers
local issuerNamespace(name) = std.get(
  std.get(params.issuers[name], 'metadata', {}),
  'namespace',
  namespacedName(name).namespace
);

{
  namespacedName: namespacedName,
  issuerNamespace: issuerNamespace,
}
