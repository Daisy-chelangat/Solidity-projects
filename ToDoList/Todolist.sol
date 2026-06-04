// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

contract ToDoList{

   // tasks has text and completed status
    struct Task{
        string text;
        bool completed;
    }

    //store all tasks
    Task[] public tasks;
     // add new task
    function addTask( string memory _text) public{
        tasks.push(Task(_text ,false));
    }

    //mark task completed
    function completeTask(uint _index) public{
        tasks[_index].completed = true;
    }

    // get total number of tasks
    function getTaskCount() public view returns (uint){
        return tasks.length;
    }


    function deleteTask(uint _index) public {
    require(_index < tasks.length, "Task does not exist");
    tasks[_index] = tasks[tasks.length - 1];
    tasks.pop();
}
}