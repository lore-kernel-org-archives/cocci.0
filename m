Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EB4606A31F
	for <cocci@archiver.kernel.org>; Mon,  7 Dec 2026 09:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=SutZBVG9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:to:cc:references:from:
   in-reply-to:content-transfer-encoding:subject:reply-to:
   sender:list-id:list-help:list-subscribe:list-unsubscribe:
   list-post:list-owner:list-archive;
  bh=q+ofGP1zJeSRcRImJ8NGwAHfjkJM3m6MGVP/l/WOLXM=;
  b=SutZBVG9/7D/MX045p1RK5U8XeDJHJlVhi67Mz2kCzftrUUeGgmFfJY3
   lMFUsEd449yYaXW1uG6cEBZf7jJlIiMKSAfeRyFXpzjl5KnNfFL33YJ8Y
   mQcQt9XEWFJDulDxJ+vY9WiTUEMFA1gZwYSMOQRBcdsQRD6EyexVkgWXH
   o=;
X-CSE-ConnectionGUID: ZvovaVlNRH2d2fz1o6KE9Q==
X-CSE-MsgGUID: B9Uzl/BSQAqQK5v907ZQTQ==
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
   d="scan'208";a="309219583"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 07 Dec 2026 10:35:27 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id 1CAA281B7B; Mon,  7 Dec 2026 10:35:27 +0100 (CET)
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 8B9F5817C5
	for <cocci@sympa.inria.fr>; Sun,  6 Dec 2026 17:56:35 +0100 (CET)
X-CSE-ConnectionGUID: AGvf8dhRR3GUX7xvqs17Xw==
X-CSE-MsgGUID: MBSy29PkRmeYxfKC72Mjrw==
IronPort-SDR: 6b1593c3_202YsrsMGiQes0I3SetyJFaXI8t80icOFDnlb4itkvt52nJ
 wNlJ0Mx5UPC/fNKaNcyiZV3yGVsjEJoCXsCjL4w==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0EsBAC+khVrgAQP49RaHAEBAQEBAQcBARIBAQQEAQGCE?=
 =?us-ascii?q?AKCP4FrNAQLSYRaj1OBdDCLeYdaiQKDUQIPAQMBDU4BAgQBAQECBIILgnMCj?=
 =?us-ascii?q?iUCHgcBBDUFDQECBAMCAwEBAQEBAQEBAQEBCwEBAQQBAQECAQECBAMBAQEBA?=
 =?us-ascii?q?hABATsHDjuGTw2MGgGBJIEmAQEBAQEBAQEBAQEBHQJHRAEBAQIBIx0BAREmA?=
 =?us-ascii?q?QQLCxoCGA4CAlYGARQBAYJ+giMBBhABAxAnB7s6gTKBAYIMAQEG2msfLCJdg?=
 =?us-ascii?q?WsJFYEKLgGFc4JuAYY3g0l6Jw+BVUSBPAuCej6EQ3yCYIJqgiaBDIJRl1BSe?=
 =?us-ascii?q?BwDWSwBVRMXCwcFgSVDAyovLSNLBS0dgSM7FxEeWBsGBRIgKkBDW4ESgQNbg?=
 =?us-ascii?q?SsmXQECH0QtFYF2AoJRgSMCWwIBRkEOB0VTCSVDEkckIggSCQETGiwKgRo1P?=
 =?us-ascii?q?AkmBDsVDFsMCxoFGkcIAgsCDHIoERATHRwkLwUXJjwbB4EMJx0bFw4CKAYVI?=
 =?us-ascii?q?QuBCxoFB2ZtPTcKCxkEPZYQgxiBFoJcxk00B4I5gW2BaQyfcAYTL4QEjRSGP?=
 =?us-ascii?q?BCTD5kII6knggAigVwzGiSDNlADGQ+OIgwWhBPNPkcyPQIHAgcOAwuFRAEBj?=
 =?us-ascii?q?FaBTgEB?=
IronPort-PHdr: A9a23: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
 IUDQPlXWQ5tfhv1IltoFpoOLcUuNg4=
IronPort-Data: A9a23:f+um16zHdj3fhuAefr96t+cuwirEfRIJ4+MujC+fZmUNrF6WrkUBn
 TMWWGiOafjfMDOkfdh/YNnl8RgDvcfdzIJjSAQ5rC00HyNBpOP7WeiUfxz6V8+wBp2aHRg/t
 63ySfGZcZtqFieEzvuJGuK8xZWp/fjQHtIQMMadZGYpA1MiE3974f5as7ZRqpZyhtSkCB+6t
 9r3osnOUHeowDcc3lg8sspvkzsx+q6j0N8klgZmP64S5geAzyN94K83fMldEVOoGuG4IcbhH
 44v/JnhlkvF8hEkDM+Sk7qTWiUiXr7IMAGSvWFdUq6kjwIqjnRaPnETaZLwwW8O49m4t4gZJ
 Odl7PRcei9wVkH4o9nxZjEEe81IFf0fqeWfeRBThuTIp6HOWyOEL/yDlyjaN6VAkgp8KTgmG
 fD1tFnhx/1M7g676OvTdwViuigsBODEIo1PtnFa92r2MMZ5UY7aWPyV1cANiV/chugWdRrfT
 88edCYpcxnKJRFCUrsVIMhnxqHy3Ca5KmAe9Dp5poJvi4TX5Cl4yrvwK5z4ftKQRMNatlmVr
 CTK8gwVBzlDaoDPmGHdriLEaunnuAnASdhDLL6C8/NbkFOw7TNJLR8MSg7uyRW+ohXiC4oEe
 xN8FjAVhaM1/0eqZsLsWgWx5n+CpB8VHdRKe9DW8ymIzbfIpRmUDC4IQ1atdeDKqucfaiIkh
 lOJpemyKgFf762LUGnEqYeL+Gba1TcuEYMUWcMTZScoi+QPTak2iQ/TCMluGui5g7UZ+A0cI
 Rjb9kDSZJ1J16bnMplXG3ia3FpAQbCUH2YICv3/BD7N0++ATNfNi3aUBafnAQZod9rJFgLR4
 xDoauCf6+YJFtmWmUSwfQn5J5nwv6ztGGSE3zZHRsB9nxzzoSLLVd4KvllWehwzWu5aImCBX
 aMmkVkBjHOlFCH6NfcvC29wYux2pZXd+SPNDayINooWPsYhJGdqPkhGPCat4owkq2B0+YlXB
 HtRWZ/E4a8yUPw9kmiFVK0G3KU1xysz42rWSNqph16kyLeSLjrdA7sMLFLEPKhz4bKmsTfl1
 Y9VF/KL7BFDD8z4QC3cqrAIIX4wcHMUOJHRqu5sTNClHDZIIm8aJsH0/aIAYK1gxqRcqffJ9
 CqyW2he01vOukfEIgSrNFFmMa3jba9ioSgFPAgpB1KJ2mciU6mr/qwwZ5s6Rph51e1BnNpfb
 egJRNWEOdtLEg/4wjU6aYLviaBTbzG5rFuqEwv8RxZnZL9mZQjC2uG8TzvV7CNUUxaG75ovk
 YOvxibwYMQlRT07KO30dfj27Ve6nUZFqdJIR0GSf+ViIhT9wrNLdR70oOQ8efwXCBP5wTCf6
 QaaLDEYqcTJoK436NP5vr+Fnaj4D9pBGldmIEeD4YaULSX6+k+R8b1EWsuMfhHfUzrQ04emb
 uN30fr9EaMmmHBnjolCKItonJkOv4bXm7xnzwpfDCrqaXavAeheOXWo55REmZBM4b57gjGIf
 Hyz1ONUA4jUB/O9ImUtfFIkSs+hycArniLj6KVpAUfiuw5y0rm1cWRTGBiurh1tDqF5AKY4+
 9gxvcUT7xGN0jBxAOmnkxJ7ymWoBV4DWpUBqZs1LtLKiA0q61caer3aKHb8z6+uYuV2EHsBA
 2Grlo/doY9D12z+c3YXPlrc79p33JghlkhD8w4fGg6vhNHAuM4S4DRQ1jYGFiJu0RRN1rNIC
 FhBbkFaC/2HwGZ1uZJlQWupJgBmAS+Z8GzXz38itjXQb2usZ1z3AFwNA8S/12FHzDsEZRlex
 q+S90j9WzWzfM3R4Do7aXQ4l9PdF+5O5i/ws+H5Of+aHqsKQyvv2Y6vQmsqlyHJI+0MgG//m
 O0729ooNIPaM3YLrrwZGruq8+0aaCq5KVxoRdBj+6I0Hl/gRgyi5AjWK22MfpJiGv+b1265F
 M1kGexXXTucyiulj24WFIwMEZBOjd8r49s+RZ36LDU4oZ+ckCFbtrDI/C3yrWNxfdRKlPw5C
 4LOdgCtFn6bqmtUllTs8uhHY2qzZMVdbxzW8uqawvQAKM8Fkec0amA08OK+kEu0OTtd3SC/n
 V38dYrJ6dd92KJQn4fIOYdSNTWecN/ceryBz1Gujo5oc9jKD/briyoUjVvWZyJtIrobXoVMp
 4Sn6dLY8hvMg+crbjr/hZKEKqhu4PeyVspxNubcDiFTvQmGaf/WzyozwUKKAr0Xr4oF/eiif
 RWyV+Wof91MW9t9+mxcWxIDLzkjUZbIfoXSjgLjic+TCyot8x3Nd/Km0n7LUVt1VAE1P7/GN
 wulnMr2u/55qt1ACiZRUrsiS9V9LUT4UKQrS8zpuHPKRiO0i1eFof35mQBm9TjPDWKeHd3n5
 Y7eACLzbwm2pLqC2eQxX1aeZfHLJC0VbSgMkkMhFxpejjenECgZIO5bPZhu5lS4VMDt/MmQW
 d0PRDJK5ebBsfBsbhj2ptjuNutaLvJbIc/3f1TF4GvNAxpbx+q87H9J6SpqpXt7EtcmICdLN
 vlGkkDN0tONLl2FiArdCjFXQQuq+x8C+k81xA==
IronPort-HdrOrdr: A9a23:rs6rCq4K8QI3Kmr30QPXwCfXdLJyesId70hD6qm+c20wTiXqrb
 HJoB19726PtN9xYgBapTnkAsS9aF7/1bovpbMQM7CrQRX8tAKTR72KgrGC/9SNIVyGygcZ79
 YZT0EcMr3N5DpB4/rSxAWjCd4vzJ2m97q0jeDVwx5WJz2CApsIh2hE40SgYypLrWJ9dPgE/f
 Snl696jgaBPVIKc8+8Gn4JZOTbocbX/aiWHiLuSyRXizVnllmTmcPH+vWjr2sju7gj+9sfzV
 Q=
X-Talos-CUID: 9a23:8L9bXm+guSIwf1twFaSVv2c7BM51fn3n9iz/Hn/nGXhwU+TKeUDFrQ==
X-Talos-MUID: 9a23:vDlcWAo4rVvG3KWaXmgezxRID9YyspytMkUAoIUImOLbbwlyISjI2Q==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,82,1794870000"; 
   d="scan'208";a="164893048"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDFkpugY0M4X6unMoj/2NxOX4NGEZk4Yx/rgYP?=
 =?us-ascii?q?JrbHmLGuygI54db8kcclxaD5+D5tl+yzEWgEKpsvMV86XV3TzsZ1tveq?=
 =?us-ascii?q?k88lplk2n3479aomy6cSD96MdCMCmuCCBTCNSs10cUytmStJKkgh6hdk?=
 =?us-ascii?q?6KHbgkxbBKYzdbMNrpdXeyAw=3D=3D?=
Received: from mout.web.de ([212.227.15.4])
  by mail3-smtp-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:56:35 +0100
DKIM2-Signature:  i=1; m=1; t=1796576194;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGNvY2NpQGlucmlhLmZyPg==;
 d=web.de;
 s=s29768273:rsa-sha256:PvEavKOp0QxFRJhhclZxlRAsrCns
   3YSORaW3te5U9KSGT8SW05hSlMrdbZgktQNCzjAgSDwWudSAWVwYuhNl4PmMtHDZMOKlKsE+ya8
   L/Wg+FpAZ/3iiMHsPvQqoA/OwXcB9IXqQfuZKfcQJ6osWs8Yu37T1IZ+/Ms34Bg7lbJTvgjjQ16
   XArORJqvVxWPNRdCTZIpHCnReIwGUM+QddxEF7q6bZ3W2h3b4mhvI5YQk+5giWAoUo2p/a/CbUb
   Q3PhFOqdwaRM4OuatdSw3Pm1AScLUL+WX/gaKhIwjXJfHZ8gzWqeSGta+0UqHbNhngS97DxdRxH
   65RVjrlQ0+AIlg==;
Message-Instance:  m=1;
 h=sha256:
   gwU9vXQr3auJAf8/NfPAM7yG4oKuzZkDbWyXbQAFig8=:
   q+ofGP1zJeSRcRImJ8NGwAHfjkJM3m6MGVP/l/WOLXM=,
  sha512:
   pJlHPkEMKGDnG9RMsDBRjbxKFD888VJjvBSmSXnAj1abRK44btH/qRCDSva0DWOqzKdYDXpNWrOpO/4RR/YcGA==:
   bKXqNoHFWNm92Y7OIUasTnGHXI9qJkUH3EZS2lYkGF1lGQWxgGCY9QOmisMqaJClqhpNUnfCO8Lfy7qHC/BZnA==;
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1N3Gkg-1yaMIa293K-00yTaJ; Sun, 06
 Dec 2026 17:56:26 +0100
Message-ID: <7b8541dc-5689-49f8-9ad0-0193cc23ecf1@web.de>
Date: Sun, 6 Dec 2026 17:56:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Julia Lawall <Julia.Lawall@inria.fr>, cocci@inria.fr
Cc: tools@kernel.org, kernel-janitors@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>
References: <1c9f48d5-4d49-4dbb-ac3b-092435fb3589@web.de>
 <D12141C6-106F-4935-9B7C-39A1ADFB99E6@inria.fr>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <D12141C6-106F-4935-9B7C-39A1ADFB99E6@inria.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:AS6fLZ/AeZC8oWhZnpkG/xLf6+Kq4/g3ZPggWgO4bss7dWFE/tY
 UL44rimNALCEnAgczXmIwlEVuXcDESJvQf1DJgz0LbWDeyZFtw7yGzWjrUdJD4AGNuL+hn2
 JAzjlZLSi6/15DOfnwZoBJBIcHGs3Wal+MlB9bAFHF8+bOuoEFeWPfZHe57mlqtOItzcDrf
 TXV4EU4GKoSyoOfLiZjIw==
UI-OutboundReport: notjunk:1;M01:P0:ZKE/4y69sSA=;3pm8HWgMOt/XETASLzfro4OnmK0
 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
 ==
X-Validation-by: julia.lawall@inria.fr
Subject: Re: [cocci] [RFC] Detecting unchecked return values (with SmPL)?
Reply-To: Markus Elfring <Markus.Elfring@web.de>
X-Loop: cocci@inria.fr
X-Sequence: 3836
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/0Fq3L1A6TwBuUyDqQs3jQw>
X-Spam-Status: No, score=-2.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>> CWE-252: Unchecked Return Value
>>
>> How will development interests evolve further if it could be determined=
 also
>> with the help of another script variant (like the following) for the se=
mantic
>> patch language that the software =E2=80=9CLinux next-20261204=E2=80=9D =
contains at least
>> 75 function calls (in 35 source files) where the return value was not i=
mmediately
>> stored in a variable according to a single selected identifier?
>>
>> @display5@
>> expression var;
>> statement is, es;
>> @@
>> (if (request_resource(...)) is else es
>> |if (request_resource(...) < 0) is else es
>> |var =3D request_resource(...)
>> |
>> *if (request_resource(...) =3D=3D 0) is
>> |
>> *request_resource(...)
>> )
>>
>>
>> Can any coccicheck script variations become more helpful for similar us=
e cases?
>=20
> I don=E2=80=99t see why you need both of the last two cases.

Please take another look at involved case distinctions.

Return values are checked at some source code places already.


> Why isn=E2=80=99t the last one enough?
Did you try out to reproduce corresponding difference displays?

Regards,
Markus
