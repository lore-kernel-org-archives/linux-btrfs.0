Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796609435;
	b=vCpCo2d8QGI7OGsUpD4stpGNLQyq1EaQK/aD8657/ybQ5NwztvXroO2HF9cQ92MFLlkn
	 SveRTldT4S9QJz0eC7GykcamXsNmywCs2D4JkFPR4Qspw5vOjeJFOPs2qcd7s28zqwXIl
	 ZdV0vCFXoV7Is15yLxoSXx90PA6gdbBjsnP8l3YaBv+5jOwYjZJg0ZB0uIpNurO7jpIv4
	 1Wl5I97Sr49jzPP2qnBEBs9hdHo/oc0TbaMYWjYQYT2jh+KBctAoFl2rj3uhask3J4ks0
	 zQ0HqfX1WlyUbHRyT2WoqEr9OAhn1FXGHFsYS3Xzz/At6mpapWlr5GSygOjT49uM+dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609435;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:
	 Subject:Cc:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:WDCIPOUTBOUND:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ucA5OAQCkYjBgJ9kNQ3in3F8Myf3VYAXNShDyyb8bIE=;
	b=GQk2tI8/9Sv57jwpelDkIxKsCvWvxLMDUJqw2caO0F8okilUpbZTo/YxzYTQtOGrpGQp
	 PRiGp0hHOT6XlINOL6zOAzhUgfJ+JZa3dbkFstjUnrIbZvI9fgMWMB/UIlrFDPJSnFBK+
	 ndT983I8cskPn24Kap2uDVCAwEX3QeBx7zlZZ7+hwKgn0WFYN6URoqKCO1+numiyZExpG
	 5RfLc4fPqIrJM4RjVfo9mCSLU39dE9xByWjRViRaCS6KbCxsUdDXPc6Ucy8XrNbghiY2+
	 HPMt2F7DecYzPHOE/lx2rC1LZmZQ/XpO3k5Fzehrn9epTCXGMaUuzOljDReljoEYtXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=PJOdX5zC;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=R31Z5jbs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
Received: from esa6.hgst.iphmx.com (esa6.hgst.iphmx.com [216.71.154.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A602E606A31F
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 02:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A602E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=PJOdX5zC;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=R31Z5jbs
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796609434; x=1828145434;
  h=content-transfer-encoding:date:message-id:from:to:
   subject:cc:references:in-reply-to:mime-version;
  bh=1GXSE7l9E0iiN4eqLIXD2E6XYySMTLtkf7gu6Z/+eXc=;
  b=PJOdX5zCU7evFSDLg7fhH7xurRWhEeOVmGGw+IXhf8WEr2Hy7jyqR5n7
   /U2K7P/Mj26zF0I5fzLZdV+5TNEjKdvxr/7u7G5IQjrp+Cxq1Ob/JFYVY
   mkqx2JlCYIrLxcbl/ANpxYkTMhCUf0dWvrNjJlyIoBGDiw7NO9gaBZrgu
   Z3pmpJHTfviCjEmzaBqD1E15kK7tqr0hN8Oj05nC7grnRdxDEgm0zh0cZ
   GvOLiqWk9b9ZDDn2q84p2uaKDnwutJivejD0MimTjnL/5dLvT4jPsyUnK
   nW7VHzyJjiuHMa77cM4AAY3m5PiNFRsXE22io8QN+HsTgGSCiNQ9J0T/v
   A==;
X-CSE-ConnectionGUID: +1Jf+dOFQxu9QkJ96iBEIg==
X-CSE-MsgGUID: hH8nkE36TVWLa+ghSf4P6A==
X-IronPort-AV: E=Sophos;i="6.29,83,1794844800"; 
   d="scan'208";a="161017349"
Received: from mail-southcentralusazon11013010.outbound.protection.outlook.com (HELO SA9PR02CU001.outbound.protection.outlook.com) ([40.93.196.10])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 10:10:27 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=flJZid6WHFrbSxXoyAEaLnQazZDpRze1C7nO0HyFFS4x+XArVCgrlETFZRriFiCl4s5qQKT+ntZrBPDq7qHsf+7Jc8sXWVleu/xMDhhTzXSM+1MQzGjEuDrVrbvNsbMbn5v8JrnF5yq+k8nIUvyH1aFzHnAZjoF0ZSguLrLLuyL++kMODLB+1rGGauyqIiijA8IiyzvjnWcWJBTwGxzTMCBCjGGP8/yb0oWPRxvVwisfvRuPNJabnP4LQ8t6UhWyhCz/y2C4nlEnuXCaaNPirhWGPC2XPyswUZNnfAXgArAvcrHYUTX5aYXSJOV/ItZBf60WUo1tUxzsxEww2iBIjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ucA5OAQCkYjBgJ9kNQ3in3F8Myf3VYAXNShDyyb8bIE=;
 b=sc3d5s1Tlql08LlU+GNMAlAdYeo06OkEstz+HuKh8uyIdBTSjOs2pCUl9SMPR0EAK2VPj/7sclTMLgZBIRR/c7MUSZtkRvQIk6pNL/+OAivGJhx2/S0wDsdwbYacF48v6lVEa83ck5taOSIMRRkUVbk59K+oR0VdKoQfJN4radST46gG0zhxpLHgg53t9RVWIsyfRhOsw8mrQX9LdqKpdP/O/t25fi2Fq2l4mCVZxvp7Yu1Zy5pQXpMHbqHRb6luqvZ1C0qG5JzkMmZLM2KZ/YBlQjNjJ64K/M2hlxyB11ufCaOPxfbP6I0ZHX3rvs3PWMkQZBntsa5Q9CYbo9fMyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ucA5OAQCkYjBgJ9kNQ3in3F8Myf3VYAXNShDyyb8bIE=;
 b=R31Z5jbsfTJ/cm/NkfenqAtLyfKcv2iMZZ2pMAuVU4WFzxktrJLXwLhRQoBM38PryOqrMo8wVv65vKViMAcqioiIoZ6DUMkUFlIrJn/tu98NwHnFWXHC9tKsK0H6oWnkjz6ydmsGsxAJvVijfaVu3eU0iayfnox7r6ql6EUs0bg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from LV3PR04MB9258.namprd04.prod.outlook.com (2603:10b6:408:26a::17)
 by DS4PR04MB9868.namprd04.prod.outlook.com (2603:10b6:8:2fb::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 02:10:25 +0000
Received: from LV3PR04MB9258.namprd04.prod.outlook.com
 ([fe80::1d27:4d42:3be8:77f2]) by LV3PR04MB9258.namprd04.prod.outlook.com
 ([fe80::1d27:4d42:3be8:77f2%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 02:10:25 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 11:10:19 +0900
Message-Id: <DNE4VXD21NZO.O9ZH9Y5QVG3G@wdc.com>
From: "Naohiro Aota" <Naohiro.Aota@wdc.com>
To: "Johannes Thumshirn" <johannes.thumshirn@wdc.com>,
 <linux-btrfs@vger.kernel.org>
Subject: Re: [PATCH v8 04/27] btrfs: zoned: don't use active zones for
 conventional stripes
Cc: "Damien Le Moal" <dlemoal@kernel.org>, "Naohiro Aota"
 <naohiro.aota@wdc.com>, "Boris Burkov" <boris@bur.io>, "Filipe Manana"
 <fdmanana@suse.com>, "David Sterba" <dsterba@suse.com>, "Josef Bacik"
 <josef@toxicpanda.com>
X-Mailer: aerc 0.21.0
References: <20261125102956.266389-1-johannes.thumshirn@wdc.com>
 <20261125102956.266389-5-johannes.thumshirn@wdc.com>
In-Reply-To: <20261125102956.266389-5-johannes.thumshirn@wdc.com>
X-ClientProxiedBy: TY6PR01CA0041.jpnprd01.prod.outlook.com
 (2603:1096:405:3bd::11) To LV3PR04MB9258.namprd04.prod.outlook.com
 (2603:10b6:408:26a::17)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR04MB9258:EE_|DS4PR04MB9868:EE_
X-MS-Office365-Filtering-Correlation-Id: b6a14ff9-8c94-43be-51b4-08df540741b2
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|19092799006|376014|22082099003|18002099003|10067099003|56012099006|260925021911599003|260925021311599003|260925022911599003|261102123227099003|261021123027099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261026121527099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Z9PUt7SMhMBxlGivNR4RGwF2MWspQaxBteLI966owTk0t8ezqQB1JUvdPYxpd+9XIN0QTBXMlscsqPMB+AhSQuCmolnFxMkGUkDu0cg22swREuenpaELRJZd61Nr26MDMrsf1zB9uPVpwOHcYZp2xByYxKVR/wZoQbJ68fE+epGIhwCkuf2C06C1aBCVyuWY+x60Vjkbf9wsy6hxN7WiOkI0qicZ1GqH+WKdMo2dl4iCyOt/VrA2difgJ2I+wgjVRIurlApX+pEdWB2SQJcNwY+CZ5e+3sgFpIWYCUZOQXu851WyIBD3/Xzkv1/11FOF7ZQUC0/mpGjEeGV5jG3tym94mSZlY0Mjs2jWpIzri+Zgwzq72H+dIesTaIzvu93HRiVtYLEcrp4T1k38t2yCm5yODoMHJY51U4bLm2DJ2Tmp+MXn//GUFSYFbqNWaMHvkDlOHTl8i1qwi+ZGQoY3q1pURAab7myc6BadOqNs8uORN/rjDOvGlc51j+Xsm4gmfVRXZQ3LngBPyt8KMQyawDup8V5DqtTcPL4LUSGNV01Coi3A2SBMLROT4d6E2J70FuDXNZ4Z5aDVdQsR4MywWSXFwao41eV8KHZZkp8NbTJIdgGvDLGkDLkVdV+UZiVqWEAV1AIo5rRl9oZ5eZhWE0V8CHTH4EAUSIm/IUxVNR0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR04MB9258.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(19092799006)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(261102123227099003)(261021123027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MC9BUTFRSm1qOVI3Q2ZWd1NYZCsycWJhV2hnR0FVZU42cUhHeWhiYjl3SFpz?=
 =?utf-8?B?dkFjRm8zR0FpRi9rTFBxS1JCaUpYckc5cU1MYUZXTDlqeTZ4TEVQbm1VSGdL?=
 =?utf-8?B?SmJaSFN4NFJLZmtGMVBRbVdOM05uditZNmppQit5N2k1TmdRVnhXRno2eGRP?=
 =?utf-8?B?S1NuSTVyN0x5ZHQ4aHAwRWUvWFgrTzVkYlIrM0FGNk10SUU5bk52NUZwWm12?=
 =?utf-8?B?VkR6cnBGRnorVjVNMHdjaUpKcHlKTktVaHROU2lNMDdsRGx1QWFZUnlKR0Qw?=
 =?utf-8?B?d2lNOENLN2gvZm5MRE9mcTR4NWpyRnV0eHppMG83QndMRkhUQXFFdHdqdGlU?=
 =?utf-8?B?a3hkODVndm1sR0lNaU1CVndsblZlSERxSFZCYU9HVm5yOGZESWEwOTBoUk5u?=
 =?utf-8?B?WDBwY0czWGhZQjdpVXpPUWZmeTk4Z21GT0JLOU9GSlZjQlBzQU5Kdk9OY3lI?=
 =?utf-8?B?TGcvSHMxamxwS0E0RFp1UlpQcjVJRFQ2YnY4enlMQWJLV1RzZ0xSL1A4alNa?=
 =?utf-8?B?d2hJVEhNT3paWHkyTzkxSUNmQ0xyLzZwaWdoV2hCVWY1MGhJU1dwUS83VzJS?=
 =?utf-8?B?eTFjNmwvWUxKTVRUVDlKdFk5OThYd0RXOHB2d1kySU9VSytnUkJMTUlwQlBW?=
 =?utf-8?B?RkYzYnBab2x0KzYvOFBKTWVYTHR0SmFycjBXVXBWU1FXZFFCZHZtR3UxRFNG?=
 =?utf-8?B?WGtVV3dqbTV1c0RMSGtMT0xKT1JROU91TXZTdG5yejlWUDB1VVA4bkttYUR3?=
 =?utf-8?B?NXFKSmJhOWxtR2xkblVTTktwM1lYMXVOOUJXQWdJODI2VEhaSFQxMWI4VjR3?=
 =?utf-8?B?RTNPbHFPNGZ4RWhiRXBoMEh0N1hIa1JCZXA2M0JvejZTNkdEczZmaTlPS1dv?=
 =?utf-8?B?WXZQcS9rMFQzMkR6dkMxRW5na2xtRjVwUnNKbktWMlRaWS85NStiRXVHNTFx?=
 =?utf-8?B?Vzd0T2ZlbFBpQlpjL05WQ0hGQ3plUTJjQjVTcndKQWJ1OE1FWmpBV2gyOTRN?=
 =?utf-8?B?ZWYyQkhGTGpOblJwd3RZLzRHWTdHVkVoWVZUa09JT0V6R3hmUjg1L1hGamVS?=
 =?utf-8?B?a2g2YzdnN0xITmhvQ1ZYZnZaa2svYWZBNXRzekZxejZyUlBPVjlaSkRFRUZZ?=
 =?utf-8?B?Y2lqd3k0NDlqaHh6aE5HeFdZQTF0VmhETnl4NldKUmYyV255NFRhQ1N6VEpz?=
 =?utf-8?B?ZWtKd2dIUnd0YWxMRUlWdlJZZ0YrWUNLZGNWVW5PZ0VaTGswOEZJN3FwcXJR?=
 =?utf-8?B?TzZrZWw0OWIwTGlsNVhJWWZQaVEzeEVQMCtBVmVFSjh5U2hlbklsM1g1SFBv?=
 =?utf-8?B?Q0ltZ1pvZERmTExaVlUyT2R4WGN5cUxJVEpTTGxOcGhldXk2Nlp1WHNGOFNF?=
 =?utf-8?B?bHh4V01sM0NSbFpoTjljYkJTWlk5c2s3aVNtdVhMS3grSWtCV3c4a05nQW05?=
 =?utf-8?B?am1Gd3FIbzkwZUtDb0o5U0RDV0UrUzdwQmpidkVkS0ZweU5TRUFBVjFFbHJ6?=
 =?utf-8?B?aE9XYjBSVU15T0FZYU4yaGtvUEM0TEkzeXNYSkJCRDBtdC9pc0I1SnBSZXV2?=
 =?utf-8?B?bVhoTnN3MEJLZ2JpTXkyRmFHamxOUE1oV3BRQzA4aUpOQVhHOHRPa2NEMm5y?=
 =?utf-8?B?bGxZQ2NKbVpRRnFmb1RQUnk2MUdHc29XZHRPSTlFWmxTRDRJTDNVcVNmRXM1?=
 =?utf-8?B?UVlNWSt3R205c0pEZWVHY1dTSTIxMUlRNllib0ltZ0NURzMwK2RzelA1d3Fi?=
 =?utf-8?B?ZHFVUWsrS2ZkVkR3SUpiYnBwUzZGcHl5WmhMWk43Z1kxMDRNdjltTFVyalFw?=
 =?utf-8?B?OC9yVDF2Nk9rMStBMUhscGdqTmdVQ2pHSHRKdHhyKzJIMGdyM2RYaDc1VkJw?=
 =?utf-8?B?aGVzYnV1YWN3RFNCNzkzaE0wemdyR0o3UTd3VTQrT1dHY0JCWXp5aThSdmQw?=
 =?utf-8?B?ZzlvNmc1c243aVRScFZCcjF1Z2dOQXVXT20wdHNROEkzYnZrU0dGMkNGV1V1?=
 =?utf-8?B?MW1VNENqNkR2cys3ZHhCYTJ2V0hyVlVKVUVwbFlUYjJSY2luVFlOc1VVWkoz?=
 =?utf-8?B?MkJjRWlLZGNlYTE5SytFSThwekVlV3l3QWZPSEFOZlZrenBmdGZLSFlsaUl5?=
 =?utf-8?B?ZFpOR2RwSDBBeURVb1lSV3A0NitqY1YvY2RGUkdkRnFYTjBMTGNhL1Z2UUwr?=
 =?utf-8?B?ckkwZ21wRGFMV0toSXdtZFVsUng2R1lDQ2tLTFpQa3BBc2x0L1huTVF3UFor?=
 =?utf-8?B?NHNTU21NTzBJb242TS9Ld3ZHWGtXQmRmSFVNWjNvYXpvL29SbEpTaFJWcStE?=
 =?utf-8?B?YUprWUYyMmNwOUNSeHlxcTVrK0IrMW1GRVhxRkRQakF4clpEc1BuaDVaWWNm?=
 =?utf-8?Q?iPdlscOwah6z/m6qIwdtbXyNv4kKRzgvczgpwPu5CTmvJ?=
X-MS-Exchange-AntiSpam-MessageData-1: K96x95mwJRCS2A==
X-Exchange-RoutingPolicyChecked:
	Vah35DfAL1/qKCMbhzjtb0WoEGKCvj+E1bEnnmbsZEa7yGGb0sSzz3wz2j2pDlU/CG1QR4XWxesUwyvOCYraLKVZ2d3yGKsbDn0jGZU7MmcXd6KvYkhRiDLirU///qXAdxpqbA5igZfBzBR5+LXxL97uAI3NiDP0TvLjNmnn4HFoGcVfunUvqReOU70sPG9f+h3VHFom45IGMC3TAXK4NhMNSIg1R5c9pUQ4LV/fmUYoq4ZgoBKd7K5TJOFdYxXXiPqx/3sAHOjKpNzTqnjPnCiGiCFknUWKeRwPtFjTRVXq2z9K7qAd3v4WhvTHRI8qhnX5/bxFo4SeCXaxmuu3FQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	yCoBkZrPYETUXhVMwqUVXElq3482mnkCCCpor7ZE9EmHOEtnWHdErfp0gEbWAozj1/EzCi8Bdq2HezO35MUxHR0Bc0KyadX2mBYsmWDzaWebGUtH+G6WjITT1N8y7hWWIsuRD+DNCtKsjnpO2DJNIAASyHqHlQDpCLt5UwHq2zPzFVJm89bPje87scH74rx6j8E6aF6Qy9L2wkDUeJ3QSWynsALsJ+y9cRTugk5XQ1L/3T7Rqb45ziG4dZ1Gf+8r3wsHaAjEkV+k2vBCLd+GNnbsOmrq/RLQTkRsYZkBqUgvDYtRmUDjJQyo9d9ydphh0/04a/VHHuAklYb87aGkg5pphwzsvQPOLy30oPc4s7v5YiAxg0wzyC6y3LjxERmh9fyh+GVjsZAD0G7Cb8M1FcKOT4D+4JYTc6nUVv7+ZoNnErHGNXSsnDPAPs1W2QCYvfJCIH4lH5i+NCpae7Y47bbzeWyBTfzWXckmFqbVZ59p7j6wNO7DLgl+zrpQkv3whoPUoTcUIf5p9e/QJx4GH4n85IyEMkI0TnUVGTs+cnbbBs2SDBgbshTT65VU1MHlm09YKNrj9Iv6GsgfSyy2yDOF5v17Tq/dY8IDLezMYaJl5EVy1UwnVTlOWfraaF3k
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b6a14ff9-8c94-43be-51b4-08df540741b2
X-MS-Exchange-CrossTenant-AuthSource: LV3PR04MB9258.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 02:10:25.4776
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vabkA42aLFAN1fY+S23R+R6an2AGQDYMxBltXTeg5zUkGwJxARg+h1/OtEC7N8h2XtBUGfetLYZC+mJ3g+9xTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR04MB9868

On Wed Nov 25, 2026 at 7:29 PM JST, Johannes Thumshirn wrote:
> Conventional zones never consume an active zone resource, but
> btrfs_zone_activate() and call_zone_finish() take and return one for
> every stripe of a block-group. Also the DUP/RAID loaders activate a
> block-group on an activeness mismatch between its stripes, which always
> happens when a conventional stripe is paired with an active sequential
> one.
>
> Only take and return active zones for sequential stripes. When loading a
> block-group that has both conventional and sequential stripes, the
> conventional stripes take over the active state of the sequential ones,
> so the block-group is marked active without activating anything for the
> conventional stripes.
>
> A fully conventional data block-group stays on zone_active_bgs but frees
> no active zone when finished, so btrfs_zone_finish_one_bg() must not pick
> it, otherwise the caller allocates a chunk that can't be activated.
>
> Fixes: 265f7237dd25 ("btrfs: zoned: allow DUP on meta-data block groups")
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
> ---
>  fs/btrfs/tests/zoned-tests.c |  16 +++++
>  fs/btrfs/zoned.c             | 115 +++++++++++++++++++----------------
>  2 files changed, 78 insertions(+), 53 deletions(-)
>
> diff --git a/fs/btrfs/tests/zoned-tests.c b/fs/btrfs/tests/zoned-tests.c
> index bb9969210444..df730ac3fe9a 100644
> --- a/fs/btrfs/tests/zoned-tests.c
> +++ b/fs/btrfs/tests/zoned-tests.c
> @@ -44,6 +44,7 @@ static int test_load_zone_info(struct btrfs_fs_info *fs=
_info,
>  	struct btrfs_chunk_map *map __free(btrfs_free_chunk_map) =3D NULL;
>  	struct zone_info AUTO_KFREE(zone_info);
>  	unsigned long AUTO_KFREE(active);
> +	unsigned int nr_active, nr_missing =3D 0;
>  	int ret;
> =20
>  	bg =3D btrfs_alloc_dummy_block_group(fs_info, test->bg_length);
> @@ -80,7 +81,10 @@ static int test_load_zone_info(struct btrfs_fs_info *f=
s_info,
>  		zone_info[i].capacity =3D ZONE_SIZE;
>  		if (zone_info[i].alloc_offset && zone_info[i].alloc_offset < ZONE_SIZE=
)
>  			__set_bit(i, active);
> +		if (zone_info[i].alloc_offset =3D=3D WP_MISSING_DEV)
> +			nr_missing++;
>  	}
> +	nr_active =3D bitmap_weight(active, test->num_stripes);
>  	if (test->degraded)
>  		btrfs_set_opt(fs_info->mount_opt, DEGRADED);
>  	else
> @@ -101,6 +105,18 @@ static int test_load_zone_info(struct btrfs_fs_info =
*fs_info,
>  		return -EINVAL;
>  	}
> =20
> +	if ((ret || nr_active + nr_missing !=3D test->num_stripes) &&
> +	    test_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &bg->runtime_flags)) {
> +		test_err("block group marked active before all stripes were checked");
> +		return -EINVAL;
> +	}
> +
> +	if (!ret && nr_active && nr_active + nr_missing =3D=3D test->num_stripe=
s &&
> +	    !test_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &bg->runtime_flags)) {
> +		test_err("block group with all present stripes active not marked activ=
e");
> +		return -EINVAL;
> +	}
> +
>  	return 0;
>  }
> =20
> diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
> index 4623ebe5dbd3..0b29d15b9fab 100644
> --- a/fs/btrfs/zoned.c
> +++ b/fs/btrfs/zoned.c
> @@ -1433,8 +1433,7 @@ static int btrfs_load_zone_info(struct btrfs_fs_inf=
o *fs_info, int zone_idx,
>  }
> =20
>  static int btrfs_load_block_group_single(struct btrfs_block_group *bg,
> -					 struct zone_info *info,
> -					 unsigned long *active)
> +					 struct zone_info *info)
>  {
>  	if (unlikely(info->alloc_offset =3D=3D WP_MISSING_DEV)) {
>  		btrfs_err(bg->fs_info,
> @@ -1445,15 +1444,12 @@ static int btrfs_load_block_group_single(struct b=
trfs_block_group *bg,
> =20
>  	bg->alloc_offset =3D info->alloc_offset;
>  	bg->zone_capacity =3D info->capacity;
> -	if (test_bit(0, active))
> -		set_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &bg->runtime_flags);
>  	return 0;
>  }
> =20
>  static int btrfs_load_block_group_dup(struct btrfs_block_group *bg,
>  				      struct btrfs_chunk_map *map,
>  				      struct zone_info *zone_info,
> -				      unsigned long *active,
>  				      u64 last_alloc)
>  {
>  	struct btrfs_fs_info *fs_info =3D bg->fs_info;
> @@ -1504,13 +1500,6 @@ static int btrfs_load_block_group_dup(struct btrfs=
_block_group *bg,
>  		return -EIO;
>  	}
> =20
> -	if (test_bit(0, active) !=3D test_bit(1, active)) {
> -		if (unlikely(!btrfs_zone_activate(bg)))
> -			return -EIO;
> -	} else if (test_bit(0, active)) {
> -		set_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &bg->runtime_flags);
> -	}
> -
>  	bg->alloc_offset =3D zone_info[0].alloc_offset;
>  	return 0;
>  }
> @@ -1518,7 +1507,6 @@ static int btrfs_load_block_group_dup(struct btrfs_=
block_group *bg,
>  static int btrfs_load_block_group_raid1(struct btrfs_block_group *bg,
>  					struct btrfs_chunk_map *map,
>  					struct zone_info *zone_info,
> -					unsigned long *active,
>  					u64 last_alloc)
>  {
>  	struct btrfs_fs_info *fs_info =3D bg->fs_info;
> @@ -1562,15 +1550,6 @@ static int btrfs_load_block_group_raid1(struct btr=
fs_block_group *bg,
>  				  btrfs_bg_type_to_raid_name(map->type));
>  			return -EIO;
>  		}
> -		if (test_bit(0, active) !=3D test_bit(i, active)) {
> -			if (unlikely(!btrfs_test_opt(fs_info, DEGRADED) &&
> -				     !btrfs_zone_activate(bg))) {
> -				return -EIO;
> -			}
> -		} else {
> -			if (test_bit(0, active))
> -				set_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &bg->runtime_flags);
> -		}
>  	}
> =20
>  	if (zone_info[0].alloc_offset !=3D WP_MISSING_DEV)
> @@ -1584,7 +1563,6 @@ static int btrfs_load_block_group_raid1(struct btrf=
s_block_group *bg,
>  static int btrfs_load_block_group_raid0(struct btrfs_block_group *bg,
>  					struct btrfs_chunk_map *map,
>  					struct zone_info *zone_info,
> -					unsigned long *active,
>  					u64 last_alloc)
>  {
>  	struct btrfs_fs_info *fs_info =3D bg->fs_info;
> @@ -1676,13 +1654,6 @@ static int btrfs_load_block_group_raid0(struct btr=
fs_block_group *bg,
>  		if (!IS_ALIGNED(zone_info[i].alloc_offset, stripe_len))
>  			has_partial =3D true;
> =20
> -		if (test_bit(0, active) !=3D test_bit(i, active)) {
> -			if (unlikely(!btrfs_zone_activate(bg)))
> -				return -EIO;
> -		} else {
> -			if (test_bit(0, active))
> -				set_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &bg->runtime_flags);
> -		}
>  		bg->zone_capacity +=3D zone_info[i].capacity;
>  		bg->alloc_offset +=3D zone_info[i].alloc_offset;
>  	}
> @@ -1706,7 +1677,6 @@ static int btrfs_load_block_group_raid0(struct btrf=
s_block_group *bg,
>  static int btrfs_load_block_group_raid10(struct btrfs_block_group *bg,
>  					 struct btrfs_chunk_map *map,
>  					 struct zone_info *zone_info,
> -					 unsigned long *active,
>  					 u64 last_alloc)
>  {
>  	struct btrfs_fs_info *fs_info =3D bg->fs_info;
> @@ -1828,13 +1798,6 @@ static int btrfs_load_block_group_raid10(struct bt=
rfs_block_group *bg,
>  		    zone_info[i].alloc_offset =3D=3D WP_CONVENTIONAL)
>  			zone_info[i].alloc_offset =3D raid0_allocs[idx];
> =20
> -		if (test_bit(0, active) !=3D test_bit(i, active)) {
> -			if (unlikely(!btrfs_zone_activate(bg)))
> -				return -EIO;
> -		} else if (test_bit(0, active)) {
> -			set_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &bg->runtime_flags);
> -		}
> -
>  		if ((i % map->sub_stripes) =3D=3D 0) {
>  			bg->zone_capacity +=3D zone_info[i].capacity;
>  			bg->alloc_offset +=3D zone_info[i].alloc_offset;
> @@ -1865,27 +1828,35 @@ int btrfs_load_block_group_by_raid_type(struct bt=
rfs_block_group *bg,
>  					unsigned long *active, u64 last_alloc)
>  {
>  	struct btrfs_fs_info *fs_info =3D bg->fs_info;
> +	const unsigned int nr_active =3D bitmap_weight(active, map->num_stripes=
);
> +	unsigned int nr_missing =3D 0;
>  	u64 profile;
>  	int ret;
> =20
> +	/* Missing stripes are never active, ignore them when activating. */
> +	for (int i =3D 0; i < map->num_stripes; i++) {
> +		if (zone_info[i].alloc_offset =3D=3D WP_MISSING_DEV)
> +			nr_missing++;
> +	}
> +
>  	profile =3D map->type & BTRFS_BLOCK_GROUP_PROFILE_MASK;
>  	switch (profile) {
>  	case 0: /* single */
> -		ret =3D btrfs_load_block_group_single(bg, &zone_info[0], active);
> +		ret =3D btrfs_load_block_group_single(bg, &zone_info[0]);
>  		break;
>  	case BTRFS_BLOCK_GROUP_DUP:
> -		ret =3D btrfs_load_block_group_dup(bg, map, zone_info, active, last_al=
loc);
> +		ret =3D btrfs_load_block_group_dup(bg, map, zone_info, last_alloc);
>  		break;
>  	case BTRFS_BLOCK_GROUP_RAID1:
>  	case BTRFS_BLOCK_GROUP_RAID1C3:
>  	case BTRFS_BLOCK_GROUP_RAID1C4:
> -		ret =3D btrfs_load_block_group_raid1(bg, map, zone_info, active, last_=
alloc);
> +		ret =3D btrfs_load_block_group_raid1(bg, map, zone_info, last_alloc);
>  		break;
>  	case BTRFS_BLOCK_GROUP_RAID0:
> -		ret =3D btrfs_load_block_group_raid0(bg, map, zone_info, active, last_=
alloc);
> +		ret =3D btrfs_load_block_group_raid0(bg, map, zone_info, last_alloc);
>  		break;
>  	case BTRFS_BLOCK_GROUP_RAID10:
> -		ret =3D btrfs_load_block_group_raid10(bg, map, zone_info, active, last=
_alloc);
> +		ret =3D btrfs_load_block_group_raid10(bg, map, zone_info, last_alloc);
>  		break;
>  	case BTRFS_BLOCK_GROUP_RAID5:
>  	case BTRFS_BLOCK_GROUP_RAID6:
> @@ -1895,6 +1866,16 @@ int btrfs_load_block_group_by_raid_type(struct btr=
fs_block_group *bg,
>  		return -EINVAL;
>  	}
> =20
> +	if (!ret && nr_active) {
> +		if (nr_active + nr_missing =3D=3D map->num_stripes) {
> +			set_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &bg->runtime_flags);
> +		} else if (bg->alloc_offset < bg->zone_capacity) {
> +			bg->meta_write_pointer =3D bg->start;

So, this is to silence the WARN_ON_ONCE in btrfs_zone_activate(). As we
may want to call btrfs_zone_activate() within this checking path, how
about doing this at the top of btrfs_load_block_group_by_raid_type()?

Other than that,

Reviewed-by: Naohiro Aota <naohiro.aota@wdc.com>

> +			if (!btrfs_zone_activate(bg))
> +				ret =3D -EIO;
> +		}
> +	}
> +
>  	if (ret =3D=3D -EIO && profile !=3D 0 && profile !=3D BTRFS_BLOCK_GROUP=
_RAID0 &&
>  	    profile !=3D BTRFS_BLOCK_GROUP_RAID10) {
>  		/*
> @@ -1970,6 +1951,23 @@ int btrfs_load_block_group_zone_info(struct btrfs_=
block_group *cache, bool new)
>  	if (num_sequential > 0)
>  		set_bit(BLOCK_GROUP_FLAG_SEQUENTIAL_ZONE, &cache->runtime_flags);
> =20
> +	if (num_conventional > 0 && num_sequential > 0) {
> +		bool any_active =3D false;
> +
> +		for (i =3D 0; i < map->num_stripes; i++) {
> +			if (zone_info[i].alloc_offset !=3D WP_CONVENTIONAL &&
> +			    test_bit(i, active)) {
> +				any_active =3D true;
> +				break;
> +			}
> +		}
> +
> +		for (i =3D 0; i < map->num_stripes; i++) {
> +			if (zone_info[i].alloc_offset =3D=3D WP_CONVENTIONAL)
> +				assign_bit(i, active, any_active);
> +		}
> +	}
> +
>  	if (num_conventional > 0) {
>  		ret =3D calculate_alloc_pointer(cache, &last_alloc, new);
>  		if (ret) {
> @@ -2013,6 +2011,13 @@ int btrfs_load_block_group_zone_info(struct btrfs_=
block_group *cache, bool new)
>  		ret =3D -EIO;
>  	}
> =20
> +	if (!ret && num_conventional && num_sequential &&
> +	    cache->alloc_offset > 0 && cache->alloc_offset < cache->zone_capaci=
ty) {
> +		cache->meta_write_pointer =3D cache->start;
> +		if (!btrfs_zone_activate(cache))
> +			ret =3D -EIO;
> +	}
> +
>  	if (!ret) {
>  		cache->meta_write_pointer =3D cache->alloc_offset + cache->start;
>  		if (test_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &cache->runtime_flags)) =
{
> @@ -2462,6 +2467,9 @@ bool btrfs_zone_activate(struct btrfs_block_group *=
block_group)
>  		if (!device->bdev)
>  			continue;
> =20
> +		if (!btrfs_dev_is_sequential(device, physical))
> +			continue;
> +
>  		if (zinfo->max_active_zones =3D=3D 0)
>  			continue;
> =20
> @@ -2539,6 +2547,7 @@ static int call_zone_finish(struct btrfs_block_grou=
p *block_group,
>  	const u64 physical =3D stripe->physical;
>  	struct btrfs_zoned_device_info *zinfo =3D device->zone_info;
>  	bool cleared;
> +	unsigned int nofs_flags;
>  	int ret;
> =20
>  	if (!device->bdev)
> @@ -2547,18 +2556,17 @@ static int call_zone_finish(struct btrfs_block_gr=
oup *block_group,
>  	if (zinfo->max_active_zones =3D=3D 0)
>  		return 0;
> =20
> -	if (btrfs_dev_is_sequential(device, physical)) {
> -		unsigned int nofs_flags;
> +	if (!btrfs_dev_is_sequential(device, physical))
> +		return 0;
> =20
> -		nofs_flags =3D memalloc_nofs_save();
> -		ret =3D blkdev_zone_mgmt(device->bdev, REQ_OP_ZONE_FINISH,
> -				       physical >> SECTOR_SHIFT,
> -				       zinfo->zone_size >> SECTOR_SHIFT);
> -		memalloc_nofs_restore(nofs_flags);
> +	nofs_flags =3D memalloc_nofs_save();
> +	ret =3D blkdev_zone_mgmt(device->bdev, REQ_OP_ZONE_FINISH,
> +			       physical >> SECTOR_SHIFT,
> +			       zinfo->zone_size >> SECTOR_SHIFT);
> +	memalloc_nofs_restore(nofs_flags);
> =20
> -		if (ret)
> -			return ret;
> -	}
> +	if (ret)
> +		return ret;
> =20
>  	spin_lock(&fs_info->zone_active_bgs_lock);
>  	cleared =3D btrfs_dev_clear_active_zone(device, physical);
> @@ -3048,6 +3056,7 @@ int btrfs_zone_finish_one_bg(struct btrfs_fs_info *=
fs_info)
>  		spin_lock(&block_group->lock);
>  		if (block_group->reserved || block_group->alloc_offset =3D=3D 0 ||
>  		    !(block_group->flags & BTRFS_BLOCK_GROUP_DATA) ||
> +		    !test_bit(BLOCK_GROUP_FLAG_SEQUENTIAL_ZONE, &block_group->runtime_=
flags) ||
>  		    test_bit(BLOCK_GROUP_FLAG_ZONED_DATA_RELOC, &block_group->runtime_=
flags)) {
>  			spin_unlock(&block_group->lock);
>  			continue;

