# tasks / converts operations to tasks

    Code
      print(t)
    Output
      <gee_task> dem
        id:      ABC123
        type:    EXPORT_IMAGE
        state:   COMPLETED
        created: 2026-12-03 10:00:00 UTC
        EECU-seconds: 1.5
        output:  https://drive.google.com/x

# tasks / waits for tasks

    Code
      t <- gee_task_wait("ABC123", interval = 0)
    Message
      Task "dem": READY.
      Task "dem": RUNNING.
      Task "dem": COMPLETED.
      i Output: <https://drive.google.com/x>

