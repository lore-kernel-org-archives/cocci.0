Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C4FB606A320
	for <cocci@archiver.kernel.org>; Mon, 30 Nov 2026 15:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=IdZX48x1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:in-reply-to:message-id:references:
   mime-version:subject:reply-to:sender:list-id:list-help:
   list-subscribe:list-unsubscribe:list-post:list-owner:
   list-archive;
  bh=3lb1YB4yfL/gQ6FrocA0kRZzNqTdwipzBAosweXtTjk=;
  b=IdZX48x16PT9KtPyfbKXhDmPiVaHCEp5llJgyCRll3v1R/fzH7rh47nA
   3XhG/i9K4oAK9cwZSfE1I9Q0YioUNCYB1i20qN8o/yqf93yZF1aOklSPL
   8ceozhOKtisfpPfyUDrvbqoRl25TzsncnG5y5Tl2Z9dxIL/nGm3Vx7Puy
   E=;
X-CSE-ConnectionGUID: Z3FM3gs/T0uw7Kl17FEu8g==
X-CSE-MsgGUID: ibu8gBFeRP2FkxYu7d3YEg==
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
X-IronPort-AV: E=Sophos;i="6.27,243,1787004000"; 
   d="scan'208";a="308095469"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 30 Nov 2026 16:49:18 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id 72A4182DB5; Mon, 30 Nov 2026 16:49:18 +0100 (CET)
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 7111A81416
	for <cocci@sympa.inria.fr>; Mon, 30 Nov 2026 16:49:14 +0100 (CET)
X-CSE-ConnectionGUID: n3TFoYppTWe2g5RWzbDicg==
X-CSE-MsgGUID: 59CdAU36TYOAQKFXPEyjCg==
X-IronPort-AV: E=Sophos;i="6.27,243,1787004000"; 
   d="scan'208";a="308095447"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:49:14 +0100
Date: Mon, 30 Nov 2026 16:49:14 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Markus Elfring <Markus.Elfring@web.de>
cc: cocci@inria.fr, tools@kernel.org, kernel-janitors@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>
In-Reply-To: <992efd40-4f9f-48e3-83e8-ebff61c4f295@web.de>
Message-ID: <2143c92c-6cd4-223-dea4-b8f4e6fa97b9@inria.fr>
References: <214cdbae-b798-4ea4-8c1e-9eabdfd1663a@web.de> <3241c2f-7d9-f7e-d2f5-1e7980340c4@inria.fr> <992efd40-4f9f-48e3-83e8-ebff61c4f295@web.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Subject: Re: [cocci] [RFC] Detecting unchecked return values (with SmPL)?
Reply-To: Julia Lawall <julia.lawall@inria.fr>
X-Loop: cocci@inria.fr
X-Sequence: 3826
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-11/RVt_OFgCWs-wmxK1dwIBFQ>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On Mon, 30 Nov 2026, Markus Elfring wrote:

> >> Macro and function calls for which a return value is not assigned to a variable
> >> can be found also by a script (like the following) for the semantic patch language.
> >>
> >> @display@
> >> identifier i;
> >> statement s;
> >> @@
> >> (
> >> *i(...);
> >> &s
> > &s seems totally unnecessary.
>
> Would you find the following SmPL script variant more appropriate for
> efficient source code searches?
>
>
> @display2@
> expression e;
> identifier i;
> @@
> (e = i(...)
> |
> *i(...)
> );
>
>
> Would you be looking for more advanced data constraints here?

*i(...);

seemed completely fine.  There is no need to consider the other contexts
in which a funcion call can occur.

julia

>
> Regards,
> Markus
>
