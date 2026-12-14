package ma.morningglory.service.chat;

public interface ChatModel {

    record ChatModelResult(String reply, boolean suggestGardenerAction) {}

    ChatModelResult generateReply(String userMessage, GardenContextSnapshot context);
}
