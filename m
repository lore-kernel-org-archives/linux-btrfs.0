Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=3.72.182.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797635915;
	b=MLqyY3CaXDSmlVOZ0kCTAz+kTOWTrMmifvdIjfUgQUKezLZA/KkKZJL8344th7H2nmvF
	 KiO3wd2SPiWTGqzLTcTJbsY6QFzqWrf/KCPHoisTSXW3aduch9Iw4P6KWCvWreA+MpwB7
	 1tyAta3h9woJ2uCubJOWATPe35FIsdE7H4gazfVuX7E8oEHps8LHI9C7h2t6F9UuA5vkx
	 2+JMISjBXDWF4QYeAOqV8qzRogETGkfx+hZ2SSZdm1g/RqfQ0Hq/oyA7PXaRj1mCS/lWS
	 jquJXXWnb9np+dhYt9HPDJErATYsRPwV/t1amtxAERb5yoe6mrRjMj9AeN+fOZa/beA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635915;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Subject:Thread-Topic:Received:Received:
	 X-Farcaster-Flow-ID:Received:Received:Received:Received:Received:From:
	 To:CC:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=sBsInNlCVMr2dLqFyd8fVy3yJXgVoNehM+Eoi3ybT2M=;
	b=aXoy1e939lY4hUPT82yl2orxF0ANlaW7vdGAHXhcVWwBeVvDhVrF6z7InsOW/r03+R3Z
	 c6D/mUlB2vfSfEZZjb9EjEWbvix6FOzBKGkoXVYVP/+umJkgQVPzBQvwpB77QtfTUbAf5
	 M25usH6fFOypWWFI5XDvGvdxVgtI04BdW+sfU6J6CBYbCfyt+xZ1NscDDvwdNLpVFq/40
	 A4OkwlMKBVpBdYrcrJcgSlNJReu1vvZ9+v2B6pf2n9ikHhOIOCsO8XX4hek8FH4X9WMMr
	 nW6T7cG45CoSXQiMX9d24JhOuMqdWer1l0DJHE1E+gSdIxtxgP5Djai8KRmgDrkxRUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=DLh6jNgZ;
	arc=fail smtp.remote-ip=3.72.182.33
Received: from fra-out-003.esa.eu-central-1.outbound.mail-perimeter.amazon.com (fra-out-003.esa.eu-central-1.outbound.mail-perimeter.amazon.com [3.72.182.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1017606A32D
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 23:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1017606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=DLh6jNgZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797635915; x=1829171915;
  h=from:to:cc:date:message-id:references:in-reply-to:
   content-id:content-transfer-encoding:mime-version:subject;
  bh=sBsInNlCVMr2dLqFyd8fVy3yJXgVoNehM+Eoi3ybT2M=;
  b=DLh6jNgZ8JXTFGvKVBtEZ+eOg2EYmiekIZjeMja781f+AaPDBBh9Vk4N
   akbAakSooTimiJZoaqIcD5YomL8pyamWiw3gnaCAPYgcSzOp3fg0eXEaQ
   7SMDG3VUSTbiHPMt1nZ/jsyvidbHh80g2rO39LrGOP5ZM19rndbXNt0T4
   vj0m7k4y428nL0OKUfvyKGGzt2tDR3Xuc1i0U3eCkK6uXksJR/h6pNhuR
   RI2IlcPf4JCk9bAwWGzuRdBjv8aNMuoMoW8J8cn4Yjbj79AZE2oBfKLHi
   cp9gozOvHvszSSgRvkEUK8DqlquADrAiYLyZRcSp3z01/6EKpaQuIWCH1
   Q==;
X-CSE-ConnectionGUID: 5fLfvkOFQMu7KJxW7NO9Sg==
X-CSE-MsgGUID: BTtgmq0oTBCxVrow19SA0A==
X-IronPort-AV: E=Sophos;i="6.29,114,1794873600"; 
   d="scan'208";a="24917328"
Subject: Re: [PATCH] btrfs: account freed device extents in free_chunk_space at commit
Thread-Topic: [PATCH] btrfs: account freed device extents in free_chunk_space at commit
Received: from ip-10-6-11-83.eu-central-1.compute.internal (HELO smtpout.naws.eu-central-1.prod.farcaster.email.amazon.dev) ([10.6.11.83])
  by internal-fra-out-003.esa.eu-central-1.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 23:18:30 +0000
Received: from EX19MTAEUB002.ant.amazon.com [54.240.197.232:5240]
 by smtpin.naws.eu-central-1.prod.farcaster.email.amazon.dev [10.0.19.202:2525] with esmtp (Farcaster)
 id 2b34ab30-de8f-408b-8b2e-4b21f1257d71; Fri, 18 Dec 2026 23:18:30 +0000 (UTC)
X-Farcaster-Flow-ID: 2b34ab30-de8f-408b-8b2e-4b21f1257d71
Received: from EX19EXOEUA002.ant.amazon.com (10.252.50.139) by
 EX19MTAEUB002.ant.amazon.com (10.252.51.79) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 23:18:29 +0000
Received: from EX19EXOEUA002.ant.amazon.com (10.252.50.139) by
 EX19EXOEUA002.ant.amazon.com (10.252.50.139) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 23:18:29 +0000
Received: from BEUP281CU002.outbound.protection.outlook.com (10.252.51.94) by
 EX19EXOEUA002.ant.amazon.com (10.252.50.139) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57
 via Frontend Transport; Fri, 18 Dec 2026 23:18:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mnTapxSbZab9vmmxHLwUxzzFeZY6mpu5AAeyofnxB7F44/JDrxRFzpTLaIgji4TSCabaRrB+64VDhW2WROt5D9mSudbjJQFU0tTBPYoed1trd08peCiyJp3+mClIZMJyR2BBQw0Pg6NHeeW9L0cGSgPMEYlihdnPZlULdBoJn0mjQhzH/XU0ThT8glHyN01m6gG93ipSQ5p/aKyb0bbhp0sC0DE43Y4JzYAPtzEsLDWLS2SNIKOxk0FFVL3el71XU5rXMd9r0Hg0vqt0+ZVzWSDzELtHXyG44dRSwLGA2slnwUin7Qy1tbVyp6CvmxlkEjY/tRNc7NcBnhEWdjR3sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sBsInNlCVMr2dLqFyd8fVy3yJXgVoNehM+Eoi3ybT2M=;
 b=aqG0jfYSq66LsohdsPf7bXsy4PJUZwVnWyqz9myqurvSJzH2E5FYOMhxGj0xTVsEjGecj3UrS2wGG3JeRpMCj2QQgrpCd0elc8iFrm4KCbYw63B6e2ZyxOq/43pYJEL/D31lpoUbqZ0U+wAfc4p9lIBz/Do9+kk1x+GOrxmSh1+tSfZoSB0UowlTWZL0VDmn6wIQYxe9PGfUBfDvFM5tsejnF37VmQUqcN3Byc6Gt8z0hO/qEQ7cZW1NmSZu70j5szHwTxmAaY0BJZH9X+6yka8hZoQjQh0bEgOypk8acIZvdRYqyRkS4Lwk2CEDfX4pcjdir94/56b3eYktIGB7oA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.de; dmarc=pass action=none header.from=amazon.de;
 dkim=pass header.d=amazon.de; arc=none
Received: from BE3P281MB796754.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:137::23) by BE3P281MB397991.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:141::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Fri, 18 Dec
 2026 23:18:25 +0000
Received: from BE3P281MB796754.DEUP281.PROD.OUTLOOK.COM
 ([fe80::ce81:686d:2c23:fb62]) by BE3P281MB796754.DEUP281.PROD.OUTLOOK.COM
 ([fe80::ce81:686d:2c23:fb62%6]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 23:18:25 +0000
From: "Pohlack, Martin" <mpohlack@amazon.de>
To: Qu Wenruo <wqu@suse.com>, "Pohlack, Martin" <mpohlack@amazon.de>,
	"linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>
CC: "dsterba@suse.com" <dsterba@suse.com>, "mason@kernel.org"
	<mason@kernel.org>
Thread-Index: AQHdjzfCcXdDW415Ok2wMjdKwZfQyrdjajKAgAADhgA=
Date: Fri, 18 Dec 2026 23:18:25 +0000
Message-ID: <de0eba9999f4407ccfb58a14061bd20a6ed1e334.camel@amazon.com>
References: <20261218213452.3398141-1-mpohlack@amazon.de>
	 <d50149ba-241a-4a46-a7af-2e8cf6021bc4@suse.com>
In-Reply-To: <d50149ba-241a-4a46-a7af-2e8cf6021bc4@suse.com>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BE3P281MB796754:EE_|BE3P281MB397991:EE_
x-ms-office365-filtering-correlation-id: 6b140de9-77e4-414e-0b4d-08df5d5d3756
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|56012099006|11063799006|4143699003|261009223027099003|4133799003|38070700021|18002099003|22082099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info: AJdWwyzyowg2/JnSvdjlUn/C0fFskBENKNMaeXIcMmuZUKGzIrIk8y2fwZh1m9MAUZldsTEl9LZkfJbT4eWgBP72nvfYxIX/fkK32kXods6/GdfeXU6WPLM7UBeJgVQ3k30XthW0IHhC4rpJcfQ1+a1yxtfL7tT+Qtzgta2jlmb+YByKA4fSPEq1dtEIlO3ac0ifxgF2/hOB5WwAEMI9LbnaeDHG5pSKe9mnWY8NQd2/n0p3RnRYuXCatfigfCJvZWZ7JJi68XoiBNeO8DNCNF3AgGjZOHIFe8odacl0b9Im68XDKg7zjj4Sxd+aFp46SyFPJVjDNM/pHhw4U7IIMBABv+YnxgVuGtblCRAaGLsLnRdGjMfSFBitM3yY+nxGZ0TE0QSdsjO/397RVAxnuLdJDdbxHn86clVEpw/0EYNTgSPg66AWB5aZ2v4ibMNLm6ipLviamWDc2RyiCTSy+a63Wlxh4B5QoC3rV5IsidLC3mSNSfWZE0890G3qWftnUKqvBnvsuKiyVzfCUKodfNyrdLrxKeS1ybzGZp2OwEI4ulpTU3bupxK47rUMkX2Tc+y0SoebLXGTuZ1laFzvBw/GsFYgGyqFs2R8eu05+/LmF/3bEED77L/oGrWy0da7Q2G+T2EPls1tOIMj3KihO6TuSosqoxnh4YMkznkrNSo9J31H3N/NaLnjp4bsIn96
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BE3P281MB796754.DEUP281.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(4133799003)(38070700021)(18002099003)(22082099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?aWw0a3hUeThxeUwwcmpqRHpqZ2Vtd2JTSG1GcFQ3T1hQWHJ0UE5IZFhCdjVk?=
 =?utf-8?B?bW1sczJQYlRsakdBWkFRbTRtS0JEMVlzM1JlTndoVWs1eUhxb0o4d2FPNDFt?=
 =?utf-8?B?citaNUdvQytobUg1d05MaW15TS9IS1dhSEZBQnNCYThVL0dmUkFXZndLb0F4?=
 =?utf-8?B?cnhOSHQyT0NsOHhaWldISDZyUGlQR1ZrVitBRkhZQXJJVXFsTytEUGZHU2Fa?=
 =?utf-8?B?NWVXUkYyYzlnaC9hNlNib0YyeUg3NmZqcWlzSTdnWGZMd1hiTDJ1NGMzbXVO?=
 =?utf-8?B?QmlTcXA2cTFsWis5Z2hWV2Q5WEtvdSsrSkdheSt1UTZPa2JVL29TRTMvbHUy?=
 =?utf-8?B?QTV2Z3FuV0ZXakNITUtLTll5bWQ0NVd1eFQ3alVEZFRnQndMTTMyNGgxcms5?=
 =?utf-8?B?RFJScjlWZldjY0RkSkR5OE1ON0laMUZ1Sm5yb1Urc3FJNVdJZGlNY0JTUTlN?=
 =?utf-8?B?OEswdlNrUnRPWm11RUwxcWx3T1F4V1RWQUdoZDNKcXdKQXJpTCtsYWpNR3lq?=
 =?utf-8?B?bnJhTE1XZzF6anRFdENvVjRPR0U5RU1wU2VEOEJ4Z1U1Y3RNV0l0TmUyMjd5?=
 =?utf-8?B?ZjlVQytIUE5DTm9jZVRzY2tuNEFTd29Wdk1EL2tzdXI5ZXZ2ejV3NVJJWm8w?=
 =?utf-8?B?clRMWVh6T3NZcDlyVHdLczBhWTMxdjB0ZGpKWnowYjk2dFg5b0Qrak13aEkr?=
 =?utf-8?B?ODhPRy9Bb1pIUUg2SUtmRFNQZ29JaFpzTW5KdG9NQ3FjUTFOekgzbWlTQjBw?=
 =?utf-8?B?aTdtb3IyTFpRYnBZWUdiTEtkcWJwaWxnTDNScW5WcnJQUTNWSkNsQTZ3U3pB?=
 =?utf-8?B?Tmlzb0c5UlFxb05CM3lDSUZLV2FOUFBZcHkrQUpOZlNsSW54OTZuWGlRSURQ?=
 =?utf-8?B?dERDMmYwanA0cjZJSjZ6d24yeWhWcmxSMVFuNGFQUllta00wMnJ5eXRjL1dE?=
 =?utf-8?B?ekxxS0hDbHBmaFVxbDBsODFyVGxlSmtZSFA4T2g3bThGNXE5YzN4aUhGam8x?=
 =?utf-8?B?eUpHVFBWaEtZcGgzVHp0RTNOZkRCdGlrb3pZQnE1YVJ1d2JyTGRhajlVNkx0?=
 =?utf-8?B?VVMyY0x2ZVFLbElMOHozMG1GRnpORlRBQjdDbi9vK3NValgxSnRoK0hlUFJa?=
 =?utf-8?B?WnZJMDkzSVgzbG5pbmNrV2ZZRXQxTVk3UnpibG9ieE8rTHdVaTVwSkR4WDFw?=
 =?utf-8?B?RVVVUU40U1lpS2xKOVZCOTVHSW9QaFcxVFBYRGRtVTAyeERSajhYbkJFTlhL?=
 =?utf-8?B?bjg5TmlWY3pRRXNWRXk2MFZMUjhrelYvWll4a3I0UGFuL1NuNkdRY2l2K0Vu?=
 =?utf-8?B?OThMa0FLNkQ0bThLaGMwT2N6Q2RFN2EwV3h2Y1gvY3V4ZkJCSUUwM2dycWRL?=
 =?utf-8?B?TTdPUDZ5ckRmZFJzNTUrclRtUWkvTVNpeUU2V1dNU0VSeWozQ2tycUhEb3FV?=
 =?utf-8?B?bG41U0FqNmFiTWVVMTlQaGlONW1EU0lPTmkwWWQxU0ZNV2h5Znc4ajlUQ296?=
 =?utf-8?B?dmx3NDQvRGxubzh0TGtteWZ1RWNUUFlPQmF1V2NsY2Vka3lRbHk0ZSswU3lt?=
 =?utf-8?B?a2l1NVdRcXlzTW1BS0IxcWpRZ2JZMnNRVFdiUGNFaHg5SExYbmNxa1B2MTBP?=
 =?utf-8?B?ODRsbVVtMWZPZStTWmd0SHMvajRmakI0eEpOYlVwUDBsRFZWT3BWNncwajNx?=
 =?utf-8?B?L0JsRGI2a28yZmprRTNMNXdGOTlDMStyZnFObk9MckQwa05qcUZNUzM2UG9v?=
 =?utf-8?B?N1VMNnpKSG1MYURDcU1iOU41MkRhQWRMQllPeFR2MFdYVCtJbWxpQStBYy8r?=
 =?utf-8?B?S0NDclJTbGtDWElnOUNMcW9Ob25VbnJKZjdCZVhDSGMydnRYRkRjc3YwNjZS?=
 =?utf-8?B?VmhMQXdKRGY3aUlpekMvcWFabDFSTTIyeHlUMzUrL2VyOGdzc0xvTVUrckhV?=
 =?utf-8?B?blN1R25pZVV2em8wdWlSOGlTV2hHbE9YajNZMHlCc3dnMG9laFFOZW1qZm9s?=
 =?utf-8?B?Y3drZTlpYkhmcUhSdThZL0dpeW1FRG9rcmxnNk9JZGk5WGR0a1g5bUtZTHIz?=
 =?utf-8?B?enVraTJYKzFEL3l2T2FnZnVqd2FvZmJkSUl1cEFuUE5wSGNzRWtXMzZELzdE?=
 =?utf-8?B?WTBCSmJ2WDRNK3NnRFFEVXVDeTA5aWZvMXROV1EwQm82WWtnVDEyQXh2bXFE?=
 =?utf-8?B?V09ZMTlLc2FJWGQ0dnZCbzhTRE5kc3NSYXhReGx3ZVV6ZjlPbjU5eWZzT2sw?=
 =?utf-8?B?TC9CQTl6bCtRbXNxTHVGUjdoUlVNRzlmdU1TUXIrdWZ2eTVuclVjZFlTTVE2?=
 =?utf-8?Q?j5LIyN5jjkgQ0fhITV?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <506411FCAC00494FB558B5E39C528A1D@DEUP281.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: I9o9KmU6Icl3MPngIEl11tVVzXocOGvlAOuMPmlfbJ4Zsgez7qSuzKX6lDDXDJuak/mQB0qxNK+XMIuDcKmtMbRi1fCL2OMYTxB2xwJHw8pKE2zWASt7OTALJJQ4wvcdWmwbo5epKkwDqoGlQpmQibtqx8wB8ZP+QfGvPwgK0pGQ/GjspB1j3Xx5WovztJ6vACF1wkc0i6Sl3ls1+JiZf3WHV2qPnz/tCSFt2i4D5u1TdODjy5nViACJnVRx36ixZYBn84urov1Gk/4NLjKOdC7taGSCfSFzu00AG9fOzEs0+2ZaGrSq1pJvjbuXxGA9Lom+sXgaIRuOXQJX3F9x2Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BE3P281MB796754.DEUP281.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b140de9-77e4-414e-0b4d-08df5d5d3756
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 23:18:25.1552
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ufFW5Mta35riB4p815iKNVRKW0bn104RAysPCmWBwAiGhGGTOW/7wQKs9HBN1dVQAYh1BeU24nfZJbqz9zg5HA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BE3P281MB397991
X-OriginatorOrg: amazon.de

U29ycnkgYWJvdXQgdGhhdCwgd2lsbCBjb29yZGluYXRlIGludGVybmFsbHkuCgpPbiBTYXQsIDIw
MjYtMTItMTkgYXQgMDk6MzUgKzEwMzAsIFF1IFdlbnJ1byB3cm90ZToKPiBDQVVUSU9OOiBUaGlz
IGVtYWlsIG9yaWdpbmF0ZWQgZnJvbSBvdXRzaWRlIG9mIHRoZSBvcmdhbml6YXRpb24uIERvIG5v
dCBjbGljayBsaW5rcyBvciBvcGVuIGF0dGFjaG1lbnRzIHVubGVzcyB5b3UgY2FuIGNvbmZpcm0g
dGhlIHNlbmRlciBhbmQga25vdyB0aGUgY29udGVudCBpcyBzYWZlLgo+IAo+IAo+IAo+IOWcqCAy
MDI2LzEyLzE5IDA4OjA0LCBNYXJ0aW4gUG9obGFjayDlhpnpgZM6Cj4gPiBidHJmc19yZW1vdmVf
ZGV2X2V4dGVudHMoKSBhZGRlZCB0aGUgZnJlZWQgbGVuZ3RoIHRvIGZyZWVfY2h1bmtfc3BhY2UK
PiA+IGltbWVkaWF0ZWx5LCBidXQgY2h1bmsgYWxsb2NhdGlvbiBzZWFyY2hlcyB0aGUgY29tbWl0
IHJvb3Qgb2YgdGhlIGRldmljZQo+ID4gdHJlZSwgd2hpY2ggc3RpbGwgaG9sZHMgdGhlIGV4dGVu
dCB1bnRpbCB0aGUgdHJhbnNhY3Rpb24gY29tbWl0cy4gVGhlCj4gPiBjb3VudGVyIHRoZXJlZm9y
ZSBvdmVyc3RhdGVkIGFsbG9jYXRhYmxlIHNwYWNlIGFuZCBmZWQKPiA+IGJ0cmZzX2Nhbl9vdmVy
Y29tbWl0KCkuIEFjY3VtdWxhdGUgdGhlIGZyZWVkIGJ5dGVzIGluIHRoZSB0cmFuc2FjdGlvbiBh
bmQKPiA+IGFkZCB0aGVtIGluIGJ0cmZzX2NvbW1pdF9kZXZpY2Vfc2l6ZXMoKSwgYWZ0ZXIgdGhl
IGNvbW1pdCByb290cyBzd2l0Y2guCj4gPiAKPiA+IEFkZCBhIHNhbml0eSB0ZXN0IGZvciB0aGUg
aW52YXJpYW50Lgo+ID4gCj4gPiBTaWduZWQtb2ZmLWJ5OiBNYXJ0aW4gUG9obGFjayA8bXBvaGxh
Y2tAYW1hem9uLmRlPgo+ID4gLS0tCj4gPiAgIGZzL2J0cmZzL01ha2VmaWxlICAgICAgICAgICAg
ICAgICAgICAgIHwgICAyICstCj4gPiAgIGZzL2J0cmZzL3Rlc3RzL2J0cmZzLXRlc3RzLmMgICAg
ICAgICAgIHwgICAzICsKPiA+ICAgZnMvYnRyZnMvdGVzdHMvYnRyZnMtdGVzdHMuaCAgICAgICAg
ICAgfCAgIDEgKwo+ID4gICBmcy9idHJmcy90ZXN0cy9mcmVlZC1kZXZleHRlbnQtdGVzdHMuYyB8
IDE4NiArKysrKysrKysrKysrKysrKysrKysrKysrCj4gPiAgIGZzL2J0cmZzL3RyYW5zYWN0aW9u
LmggICAgICAgICAgICAgICAgIHwgICAyICsKPiA+ICAgZnMvYnRyZnMvdm9sdW1lcy5jICAgICAg
ICAgICAgICAgICAgICAgfCAgIDkgKy0KPiA+ICAgNiBmaWxlcyBjaGFuZ2VkLCAyMDEgaW5zZXJ0
aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKPiAKPiBZb3UncmUgZG9pbmcgdGhlIHNhbWUgdGhpbmcg
YXMgeW91ciBjby13b3JrZXIsIHdpdGhvdXQgZXZlbiBjaGVja2luZyB0aGUKPiBtYWlsaW5nIGxp
c3Q6Cj4gCj4gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtYnRyZnMvQ0FMM3E3SDU5Smlq
a2RoN1M4RGVzOER6YmU3ZlFxMFUxY3RxLUM5bU9VR2MrX3pVMUZ3QG1haWwuZ21haWwuY29tL1Qv
I3UKPiAKPiBJIHN0cm9uZ2x5IGRvdWJ0IGlmIHlvdSByZWFsbHkgaGF2ZSBwdXQgYW55IHRpbWUg
ZXZlbiBjb25zaWRlcmluZyBvdGhlcgo+IHNvbHV0aW9ucy4KPiAKPiBKdXN0IHN0b3AgaWYgeW91
IGRvIG5vdCByZWFsbHkgdW5kZXJzdGFuZCB3aGF0IHlvdSdyZSBkb2luZyBhbmQgZnVsbHkKPiBy
ZWx5IG9uIExMTS4K
