// src/App.js
import React, { useReducer } from "react";
import "./App.css"; // optional for styling

// Initial student list
const initialStudents = [
  { id: 1, name: "Alice", status: "Not Marked" },
  { id: 2, name: "Bob", status: "Not Marked" },
  { id: 3, name: "Charlie", status: "Not Marked" },
];

// Reducer function
function attendanceReducer(state, action) {
  switch (action.type) {
    case "MARK_PRESENT":
      return state.map((stu) =>
        stu.id === action.id ? { ...stu, status: "Present" } : stu
      );
    case "MARK_ABSENT":
      return state.map((stu) =>
        stu.id === action.id ? { ...stu, status: "Absent" } : stu
      );
    case "RESET":
      return initialStudents.map((s) => ({ ...s }));
    default:
      return state;
  }
}

export default function App() {
  const [students, dispatch] = useReducer(attendanceReducer, initialStudents);

  return (
    <div style={{ width: "500px", margin: "50px auto", fontFamily: "Arial" }}>
      <h2>Classroom Attendance App</h2>

      {/* Student Buttons */}
      {students.map((stu) => (
        <div
          key={stu.id}
          style={{
            display: "flex",
            justifyContent: "space-between",
            margin: "10px 0",
            padding: "5px",
            border: "1px solid #ddd",
            borderRadius: "6px",
          }}
        >
          <span>{stu.name}</span>
          <div>
            <button
              onClick={() => dispatch({ type: "MARK_PRESENT", id: stu.id })}
              style={{ marginRight: "10px" }}
            >
              Present
            </button>
            <button onClick={() => dispatch({ type: "MARK_ABSENT", id: stu.id })}>
              Absent
            </button>
          </div>
        </div>
      ))}

      {/* Reset Button */}
      <button
        onClick={() => dispatch({ type: "RESET" })}
        style={{
          marginTop: "20px",
          padding: "10px 20px",
          background: "black",
          color: "white",
          borderRadius: "6px",
          cursor: "pointer",
        }}
      >
        Reset Attendance
      </button>

      {/* Attendance Table */}
      <h3 style={{ marginTop: "30px" }}>Final Attendance</h3>
      <table width="100%" border="1" cellPadding="8">
        <thead>
          <tr style={{ background: "#ddd" }}>
            <th>ID</th>
            <th>Name</th>
            <th>Status</th>
          </tr>
        </thead>
        <tbody>
          {students.map((stu) => (
            <tr key={stu.id}>
              <td>{stu.id}</td>
              <td>{stu.name}</td>
              <td
                style={{
                  color:
                    stu.status === "Present"
                      ? "green"
                      : stu.status === "Absent"
                      ? "red"
                      : "black",
                  fontWeight: "bold",
                }}
              >
                {stu.status}
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}
