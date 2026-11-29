package linked_list

List_Node :: struct {
	key:    int,
	val:    int,
	next:   ^List_Node,
	prev:   ^List_Node,
	random: ^List_Node,
}
