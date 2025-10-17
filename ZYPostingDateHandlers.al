codeunit 50101 "ZY Posting Date Handlers"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post (Yes/No)", OnBeforeConfirmPost, '', false, false)]
    local procedure SalesPostYesNo_OnBeforeConfirmPost(var SalesHeader: Record "Sales Header")
    begin
        CheckPostingDateInCurrentMonth(SalesHeader."Posting Date");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post (Yes/No)", OnRunPreviewOnAfterSetPostingFlags, '', false, false)]
    local procedure SalesPostYesNo_OnRunPreviewOnAfterSetPostingFlags(var SalesHeader: Record "Sales Header")
    begin
        CheckPostingDateInCurrentMonth(SalesHeader."Posting Date");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post (Yes/No)", OnBeforeConfirmPost, '', false, false)]
    local procedure PurchPostYesNo_OnBeforeConfirmPost(var PurchaseHeader: Record "Purchase Header")
    begin
        CheckPostingDateInCurrentMonth(PurchaseHeader."Posting Date");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post (Yes/No)", OnRunPreviewOnBeforePurchPostRun, '', false, false)]
    local procedure PurchPostYesNo_OnRunPreviewOnBeforePurchPostRun(var PurchaseHeader: Record "Purchase Header")
    begin
        CheckPostingDateInCurrentMonth(PurchaseHeader."Posting Date");
    end;

    local procedure CheckPostingDateInCurrentMonth(PostingDate: Date)
    var
        StartOfMonth: Date;
        EndOfMonth: Date;
    begin
        StartOfMonth := CalcDate('<-CM>', Today);
        EndOfMonth := CalcDate('<CM>', Today);
        if not (PostingDate in [StartOfMonth .. EndOfMonth]) then begin
            if not Confirm(StrSubstNo(CheckPostingDateMsg, Format(PostingDate), Format(Today, 0, '<Year4>-<Month,2>'))) then
                Error('');
        end;
    end;

    var
        CheckPostingDateMsg: Label 'The Posting Date (%1) is outside the current month (%2).\Do you want to proceed anyway?';
}
