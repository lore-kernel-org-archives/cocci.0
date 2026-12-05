Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312E6606A321
	for <cocci@archiver.kernel.org>; Mon,  7 Dec 2026 09:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=cgy5AnN/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=mime-version:references:in-reply-to:from:date:message-id:
   to:cc:subject:reply-to:sender:list-id:list-help:
   list-subscribe:list-unsubscribe:list-post:list-owner:
   list-archive;
  bh=L71wMf+t1g/ab8VOK9xB2qDz53qK0xyv5lcdB51QFM4=;
  b=cgy5AnN/dirB6jJxa8zYR0HxDr3l7S532Q346UOBdwT1GXvsETt82Ove
   v3B2lWXmrkjf8pL5li2cfVyzq8cGfVa4ypqhsie94S57OQq+SVxceg7G5
   +3TY7RnNwNIlCFMAROniFHbAf63t2eq2FdhyjBNy+hFKhW/gVPxY8RNN1
   o=;
X-CSE-ConnectionGUID: bJRh7a/1TpaDwAhvNGOvsw==
X-CSE-MsgGUID: rMzDslfORNmCUedIeFHXEg==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=Pass smtp.mailfrom=cocci-owner@inria.fr; spf=None smtp.helo=postmaster@prod-sympa-app.inria.fr
Received-SPF: Pass (mail2-relais-roc.national.inria.fr: domain of
  cocci-owner@inria.fr designates 128.93.162.27 as permitted
  sender) identity=mailfrom; client-ip=128.93.162.27;
  receiver=mail2-relais-roc.national.inria.fr;
  envelope-from="cocci-owner@inria.fr";
  x-sender="cocci-owner@inria.fr"; x-conformance=spf_only;
  x-record-type="v=spf1"; x-record-text="v=spf1
  ip4:128.93.142.0/24 ip4:192.134.164.0/24 ip4:128.93.162.160
  ip4:128.93.162.3 ip4:128.93.162.88 ip4:128.93.162.27 mx ~all"
Received-SPF: None (mail2-relais-roc.national.inria.fr: no sender
  authenticity information available from domain of
  postmaster@prod-sympa-app.inria.fr) identity=helo;
  client-ip=128.93.162.27;
  receiver=mail2-relais-roc.national.inria.fr;
  envelope-from="cocci-owner@inria.fr";
  x-sender="postmaster@prod-sympa-app.inria.fr";
  x-conformance=spf_only
X-IronPort-AV: E=Sophos;i="6.29,83,1794870000"; 
   d="scan'208";a="309219496"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 07 Dec 2026 10:35:25 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id D431B81B5E; Mon,  7 Dec 2026 10:35:24 +0100 (CET)
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 2D6CB80ED1
	for <cocci@sympa.inria.fr>; Sat,  5 Dec 2026 12:01:16 +0100 (CET)
X-CSE-ConnectionGUID: 66FHd2wDSjSBkHxLPvAJdw==
X-CSE-MsgGUID: X30WvMG4T4Kd2T37nHpryw==
IronPort-SDR: 6b13eefb_ezaCD4GgupxLWujST+hsMR5SpWocpPVdxZql4mz0hCLreFD
 Lg5xUq6tcUEPnBdSz7P1tPEHywWhB/LkZgm/OQQ==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0E3AgAl7hNrgTFSfUpaglmCQVqBETQEC0mEWo9TnnmBV?=
 =?us-ascii?q?YEkA1UCDwEDAQ1RBAEBAQIEhH4CjiUCHgcBBDIHDgECBAMCAwEBAQEBAQEBA?=
 =?us-ascii?q?QEBCwEBAQQBAQECAQECBAMBAQEBAhABASIZBw47hk8NjBoBgSSBJgEBAQEBA?=
 =?us-ascii?q?QEBAQEBAQEBAQEBARcCR0QCAQMjHQEBNwEPCwsPAiYCAiESAQUBHAYBEoUlA?=
 =?us-ascii?q?QZLA65Fi3KBMoEBggwBAQbeIAkVAYEJLoYIgloBgXKEChsgg0l6JxuCDYFKg?=
 =?us-ascii?q?nc+gmEChTyCaoImgQyQL4lIJgkdAwcHDg0eRg8FHANZLAFVExcLBwWBJUMBA?=
 =?us-ascii?q?gEpLw8eI0sFLR2BIzsXER5YGwYFEiAqQEIBW4ESgQNbgSsmXQECHzETLRWBd?=
 =?us-ascii?q?gKBN4EagSNdAgFGQQ4HOQxTCSVDEkckIggSCQETGiwKgRo1PAkmPxUMWwwDC?=
 =?us-ascii?q?BEJBRpHCAILAgxyKBEQEx0cJC8FFyY8GweBDCcdGxcOAigGFSELgQcEAhgFB?=
 =?us-ascii?q?1RiCz03FRlKlX6GNzZhxj2ELYR2g3eZDTODcQGnAS6HfZBdI6kWESSBSwYtg?=
 =?us-ascii?q?VwzGggbFWwGgjBQAxkPkiTMeEcyPQIHAgcOAwuSHIFOAQE?=
IronPort-PHdr: A9a23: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
 0NjMzjASvRaiL4yLQhW
IronPort-Data: A9a23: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
IronPort-HdrOrdr: A9a23:Y+abqqi09B0Qbj9kfvnatkCdIXBQXiwji2hC6mlwRA09TyXGra
 yTdaUguCMc1gx6ZJjvo6H9BEDgewKiyXcR2+Ys1NiZLXDbUQeTXedfBM7Zslrd8k7Fh4tgPM
 VbAtND4bTLZDAQsS+52njdLz9K+qj8zEnHv5ai815dCS5tcL9p9Ap0B0K2FUdsVBBaCZdRLv
 uhz/sCiT7lVngec9ihCmNtZZm6m/T70LzjJTAJbiRXizVmTgnJ1Fc5KXalN94lIlFy/Ys=
X-Talos-CUID: 9a23:DsLNMm/G5MHSu0qxDsWVvxBKNOApKGLx93XrCUyYGUJRVpS3RUDFrQ==
X-Talos-MUID: 9a23:egPPRwVUAB2c4j7q/A+33A58Eeg03/iNBBoxysoAm9GeJDMlbg==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,80,1794870000"; 
   d="scan'208";a="164842060"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDFJ35ulnH0VMiPL59uvif4VJfLgxJgOOZBzCO?=
 =?us-ascii?q?mAkFk772NL6WyV/XIPaeJ6zKeUhGNR44j00IavWo69mrS447+7H+7ojY?=
 =?us-ascii?q?FFTYj+WkTaAcG0KpHkRd8gKoeF2/0m6i1PRg9o/kincF8t3sJMtk6Gj/?=
 =?us-ascii?q?8unEn4nOBNJTxZMYhCtw/9qA=3D=3D?=
Received: from mail-dl1-f49.google.com ([74.125.82.49])
  by mail3-smtp-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 12:01:16 +0100
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1860633c88.0
        for <cocci@inria.fr>; Sat, 05 Dec 2026 03:01:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796468473; cv=none;
        d=google.com; s=arc-20260327;
        b=hHd0LliV34+uuJTCdWFEwQ+fhpkHy3vzcVwVSsS8wZ6D6t0SIhhlVN6sVVJJtaR1qn
         riiqhzbYj33d4W+rqiAwmkGVYqdOOqSfKhnrU2dOwJ5MZ0RnQ5q7O++yEYoyhx//V/A0
         +QJ/LMKLaT+7qpOJX1Sh11M3oKhrRi30C+qAIy29PSNkt1iImb1EwmLQ57phMv3xbTTN
         fCF7B+RRUjfUp4QjmIFyMLKHNha3nPs/RkxGAxVbgTDjOpaGRGoPSx53tFbccjkYjIoQ
         oGDzHvgkDJtKadNr8EhTuQsCx/7YHC+pLZgPg/4Rhs8b/aM+4+CvRDEPyxX38N3sfiQz
         ggcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L71wMf+t1g/ab8VOK9xB2qDz53qK0xyv5lcdB51QFM4=;
        fh=XtPa9ZTb/GjEqLAcTbpXQKrmQTvfEz7tiKRPGJihRuk=;
        b=sCcT5jbBW89Sce7vzX2Y6nN11Hsu2fx93P8BZIXiLpmwi1khjdJJyKxkfmFkqiUGXf
         0LHQ+9Rgl5rz23AgBZtbZHxSnDoqZ7JKVoUGh/KZB289geECoZ4RbfzL5KWMhpDQPXFK
         sJsXZ5wJe0bTBpn513fLu3sjMbxR1zWZI7kCX5tnQh78W8o83Yqgiud3azUJjPZ09nqP
         fGGKL3gsMlQCogakmMvWfIuYF7NyWee+FrixLf+OErNeSTmsY6dz2qVDkSnR7lwlI/eO
         Kow0MG7n9olkKspeAIOmbNghBNtaH4RKhEeCszdwsXwXR0dBTOmm5M0881jD7nl1oVoF
         kqKA==;
        darn=inria.fr
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468473; x=1797073273;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L71wMf+t1g/ab8VOK9xB2qDz53qK0xyv5lcdB51QFM4=;
        b=pi93BWLSeobg8dpVBICT84bQOJi158eVduFaBWkT4lDzWx+PjTr3JNGcjx+cMFDXqU
         7DpJJcftNKk2p79AZQsogkBZ80SdLq1iw6RdBpeidK9P58gPTHyg07meWMDtZ+LiIW8o
         DB0YyCC7Lb8bCe7CHMctgWM7c1HRRkJj+aMteJs3Ad2r2+UYXcvKydVLOUL/EfQu/U8N
         yCw2oi9PpwJfUtWTShvdXwLzwjyRKTZE0kBN7iVr0e5egm/njlwP7uCYwwJ2/1p3RZmP
         1SeIGStsC3RFyh74a9lN4m7s4YrnPKapwaUgGscDK6DakBthrAQydflZBMop2a04ZVLf
         /uCQ==
X-Forwarded-Encrypted: i=1; AL+hErHs1eB+8wTHSZFoamCT6c5jBZujnJ+kGR3We8/lhTeV6Hu89x+uiw1ildXCA3LfQ7c9r0ODIg==@inria.fr
X-Gm-Message-State: APuU4Z9Z1ZvUAbkSniNQM9gyBjN90eqTk5Ii4CgtHVUOI9BNdMVLt0kA
	2J44qF88WKzEK3YoKbbCZ0f7wgvnKVLthUSuSnf6ydNGkP9vYq1Zq+yGkyGHnCd32AGR3U3dDTa
	43V0nwNfLHINDSkcXV8P3yFzxZSOqTm+Z6o9yC/p+
X-Gm-Gg: AZFdTZcTBcbQK3TLznLUNkeAo6TEBdL02KcVNE1TqWWWf+4OLsf7gRXfTAddTR7QO9+
	g00HoWGEG/uxI8zgB5pwCKtL9qv+CcYmyZytbOjSxVIgocYVQ4DEsT3bhGeaxWkrFwGEM5Ame0c
	NMU3l2qO+N+UGdZzKb7W0J7CSsAigzQRSleivucP/yk/lWhJLWjPh4yZpXYIFArd6RwyxlY5aDl
	19tgok9KO3WZYpw2xdNY4U2GNIy1+pqFOZkVNrIJk37NNblZlAsaoEZEJ8KOi8wPoOvZtH9URR3
	TpnPyl84rXZOT2OEIzvoBcqGG2qCQcFooAIuDagvD6mhJRrdLe9vZlEVCJ0fU/8XuNLV+pEeMY9
	07rg/x1ZzCc6UXx5VoJyjBllcyYtHmiHnK/4hQnqCeDc0LZ6HfBoLcd1mjkZ6w6orcAQb
X-Received: by 2002:a05:701b:2203:b0:1b3:a89c:c456 with SMTP id
 a92af1059eb24-1b5d7105494mr4143806c88.6.1796468472373; Sat, 05 Dec 2026
 03:01:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123104616.226112-1-elver@google.com> <4f7c329e-d722-427e-8279-14c55fce7d71@acm.org>
 <CANpmjNP5DqQwUuO5jKOK=KM9njyBNnY5xHbL--QF=r3ZjfRELA@mail.gmail.com> <e19b049b-330b-4cc0-ae9d-1936a44a6979@acm.org>
In-Reply-To: <e19b049b-330b-4cc0-ae9d-1936a44a6979@acm.org>
From: Marco Elver <elver@google.com>
Date: Sat, 5 Dec 2026 12:00:35 +0100
X-Gm-Features: Aa3M54rSob05nu16ngWrbP_B5b8pYF1SBqI_FRlQusTW6ZZpSyTwuOrWFypHmIk
Message-ID: <CANpmjNO1-BZMZyUb9w4GmAD6YJ3naqk6wL93ja2NW=bH5LTYMg@mail.gmail.com>
To: Bart Van Assche <bvanassche@acm.org>, Julia Lawall <julia.lawall@inria.fr>
Cc: Nicolas Palix <nicolas.palix@imag.fr>, linux-kernel@vger.kernel.org, cocci@inria.fr, 
	kasan-dev@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
X-Validation-by: julia.lawall@inria.fr
Subject: Re: [cocci] [PATCH v3] coccinelle: locks: Add must_hold.cocci
Reply-To: Marco Elver <elver@google.com>
X-Loop: cocci@inria.fr
X-Sequence: 3834
Precedence: list
Precedence: bulk
Sender: cocci-request@inria.fr
X-no-archive: yes
List-Id: <cocci.inria.fr>
List-Help: <https://sympa.inria.fr/sympa/help>, <mailto:sympa_inria@inria.fr?subject=HELP>
List-Subscribe: <https://sympa.inria.fr/sympa/subscribe/cocci>, <mailto:sympa_inria@inria.fr?subject=SUB%20cocci>
List-Post: <mailto:cocci@inria.fr>
List-Owner: <mailto:cocci-request@inria.fr>
List-Archive: <https://sympa.inria.fr/sympa/arc/cocci>
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/qOFuIB2hnZemXWApUG6BXw>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 at 18:08, Bart Van Assche <bvanassche@acm.org> wrote:
[...]
> Reviewed-by: Bart Van Assche <bvanassche@acm.org>
>
> > Aside, do coccinelle scripts go through a specific tree?
> > Otherwise, I might just take it through the -kcsan tree.
>
> I assume the above question is for Julia?

Unless there are objections, I will carry this patch through the
-kcsan tree for the next merge window.

Thanks,
-- Marco
