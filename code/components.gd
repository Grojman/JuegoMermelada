class_name Components

static func find_node_by_type(parent: Node, type: Variant) -> Node:
	for child in parent.get_children():
		if is_instance_of(child, type):
			return child
		
		var result = find_node_by_type(child, type)
		if result != null:
			return result
	
	return null
