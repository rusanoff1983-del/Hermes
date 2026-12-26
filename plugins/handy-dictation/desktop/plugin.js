import { Button, Codicon, host } from '@hermes/plugin-sdk'
import { useRef, useState } from 'react'
import { jsx } from 'react/jsx-runtime'

function HandyButton({ rest }) {
  const lock = useRef(false)
  const [busy, setBusy] = useState(false)
  return jsx(Button, {
    type: 'button', variant: 'ghost',
    className: 'h-(--composer-control-size) shrink-0 rounded-md px-2',
    style: { WebkitAppRegion: 'no-drag' },
    title: 'Handy: начать / закончить диктовку',
    'aria-label': 'Handy: начать или закончить диктовку',
    'aria-busy': busy,
    'data-testid': 'handy-dictation-button',
    onPointerDown: event => event.preventDefault(),
    onClick: async () => {
      if (lock.current) return
      lock.current = true
      setBusy(true)
      try {
        host.composer.focus(null)
        const result = await rest('/toggle', { method: 'POST' })
        if (!result?.dispatched) throw new Error('Hermes не подтвердил запуск Handy.')
      } catch (error) {
        host.notify({ kind: 'error', message: `Handy: ${error?.message || 'не удалось запустить'}` })
      } finally {
        lock.current = false
        setBusy(false)
      }
    },
    children: jsx(Codicon, { name: 'mic', size: '0.875rem' })
  })
}

export default {
  id: 'handy-dictation',
  name: 'Handy Dictation',
  register(ctx) {
    ctx.register({ id: 'handy-dictation-button', area: 'composer.actions', order: 29,
      render: () => jsx(HandyButton, { rest: (path, init) => ctx.rest(path, init) }) })
  }
}
