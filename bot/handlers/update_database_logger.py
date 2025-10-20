import bot.db_client

from bot.handlers.handler import Handler
from bot.handler_result import HandlerStatus


class UpdateDatabaseLogger(Handler):
    """
    Должен быть добавлен первым обработчиком
    """

    def can_handle(self, update: dict, state: str, data: dict) -> bool:
        return True

    def handle(self, update: dict, state: str, data: dict) -> HandlerStatus:
        bot.db_client.persist_update(update)
        return HandlerStatus.CONTINUE