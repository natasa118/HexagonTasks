<template>
  <h1>Users</h1>
  <form @submit="saveUser">
    <input type="text" v-model = "newName" placeholder = "name" required></input>
    <input type="text" v-model = "newEmail" placeholder = "email" required></input>
    <button type="submit">Add</button>
    <button type="reset" @click="reset">Cancel</button>

  </form>

<br></br>
<br></br>

<table>
<tr v-for="(user, index) in users" :key ="index">
  <td>
    <input v-if="editIndex === index" type ="text" v-model = "editName" ></input>
    <div v-else>{{ user.name }}</div>

  </td>
  <td>
    <input v-if="editIndex === index" type = "text" v-model=" editEmail"></input> 
    <div v-else>( {{ user.email }} )</div>
  </td>
  <td>
    <button v-if="editIndex === index" @click = "saveEdit">Save</button>
    <button v-if="editIndex === index" @click = "cancelEdit">Cancel</button>
    <button v-if="editIndex !== index" @click = "startEdit(index)">Edit</button>
    <button v-if="editIndex !== index" @click = "deleteUser(index)">Delete</button>
  </td>


</tr>
</table>

</template>

<script>
  export default{
  data() {
    return{
      users: [],
      newName: '',
      newEmail: '',
      editIndex: null,
      editName: '',
      editEmail: ''
    }
  },

  mounted() {
    const storage = localStorage.getItem('users')
    if(storage){
      this.users = JSON.parse(storage)
    }
  },

  methods: {
    saveToStorage(){
      localStorage.setItem('users', JSON.stringify(this.users))
    },

    saveUser(){
      this.users.push({name: this.newName, email: this.newEmail})
      this.newName = ''
      this.newEmail = ''
      this.saveToStorage()
      this.reset()
    },
    deleteUser(index){
      this.users.splice(index, 1)
      this.saveToStorage()
      this.cancelEdit()
    },
    startEdit(index){
      this.editIndex = index
      this.editName = this.users[index].name
      this.editEmail = this.users[index].email
    },
    saveEdit(){
      if(!this.editName.trim() || !this.editEmail.trim()){
        alert("Name and Email can't be empty")
        this.cancelEdit()
        return
        }
      if(this.editIndex !== null){
        this.users[this.editIndex].name = this.editName
        this.users[this.editIndex].email = this.editEmail
        this.saveToStorage()
        this.cancelEdit()
      }
    },
    cancelEdit(){
      this.editIndex = null
      this.editName = ''
      this.editEmail = ''
    },
     reset() {
      this.newName = ''
      this.newEmail = ''
    },
  }

  }
</script>
