Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC0EB606A31C
	for <cocci@archiver.kernel.org>; Mon, 30 Nov 2026 13:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=q6dYEdh+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:in-reply-to:message-id:references:
   mime-version:subject:reply-to:sender:list-id:list-help:
   list-subscribe:list-unsubscribe:list-post:list-owner:
   list-archive;
  bh=uuhzhzqCPwIjPf+EmN4g6FA7OeXPh5yQ7bMm4KJcQ6E=;
  b=q6dYEdh+g37InDF+5QdGF+7nnSxQWEi+4bSsmBY9De8cYRGBXnZUajUP
   7PVnR9B4hTErKZaWkbLXQImTovVOWQ5jzjHK2kfLkn2F94rAn3XdaYWp2
   uuGI7AoPgtRLPE2UFBfOdeVy5qRBWUpot2uuCjG8q9dGDiPIboOCTEdkn
   c=;
X-CSE-ConnectionGUID: SyBbLYpjSh2gTMOMTGWw0A==
X-CSE-MsgGUID: nG2FPBcSRl6lCj/D9fLqAw==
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
X-IronPort-AV: E=Sophos;i="6.27,242,1787004000"; 
   d="scan'208";a="308061313"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 30 Nov 2026 14:52:40 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id AFF9081B20; Mon, 30 Nov 2026 14:52:40 +0100 (CET)
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 6131381B20
	for <cocci@sympa.inria.fr>; Mon, 30 Nov 2026 14:52:35 +0100 (CET)
X-CSE-ConnectionGUID: dTxN7INeQZGjJkOcq5imAw==
X-CSE-MsgGUID: YMYzEaO5QG2dIiBW5BkNSw==
X-IronPort-AV: E=Sophos;i="6.27,242,1787004000"; 
   d="scan'208";a="164277297"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:52:36 +0100
Date: Mon, 30 Nov 2026 14:52:34 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Markus Elfring <Markus.Elfring@web.de>
cc: cocci@inria.fr, kernel-janitors@vger.kernel.org, 
    linux-kernel@vger.kernel.org, tools@kernel.org
In-Reply-To: <f5c0947d-7649-4255-a6d9-77a111feb2de@web.de>
Message-ID: <83f2a22e-a4a9-1a62-df84-29246cc35e72@inria.fr>
References: <3241c2f-7d9-f7e-d2f5-1e7980340c4@inria.fr> <f5c0947d-7649-4255-a6d9-77a111feb2de@web.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Subject: Re: [cocci] [RFC] Detecting unchecked return values (with SmPL)?
Reply-To: Julia Lawall <julia.lawall@inria.fr>
X-Loop: cocci@inria.fr
X-Sequence: 3825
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-11/Zv8Uz1jt6l2RPb3z696elw>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On Mon, 30 Nov 2026, Markus Elfring wrote:

> > > Macro and function calls for which a return value is not assigned to a variable
> > > can be found also by a script (like the following) for the semantic patch language.
> > >
> > > @display@
> > > identifier i;
> > > statement s;
> > > @@
> > > (
> > > *i(...);
> > > &s
> >
> > &s seems totally unnecessary.
>
> Can the code for the SmPL asterisk alone represent also a source code search
> for a call where a variable assignment would be attempted?

No.  Not with the ;.  Coccinelle parses the code.  It doesn't search for
substrings.

julia

>
> Or:
> Do you expect to specify the variable assignment exclusion in any other ways?
>
> Regards,
> Markus
>
