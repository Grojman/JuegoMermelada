class_name Components

static func find_node_by_type(parent: Node, type: Variant) -> Node:
	for child in parent.get_children():
		if is_instance_of(child, type):
			return child
		
		var result = find_node_by_type(child, type)
		if result != null:
			return result
	
	return null


static func find_in_ancestors(nodo: Node, type: Variant) -> Node:
	var actual := nodo.get_parent()
	while actual != null:
		var encontrado := find_node_by_type(actual, type)
		if encontrado != null:
			return encontrado
		actual = actual.get_parent()
	return null
