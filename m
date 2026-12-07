Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796658646;
	b=O3hDwGsIVeHJ5Nx6UuQ2YAcAX6R9tf40ssNjvb5+2tCMHOjKUWWVkt78d2gq9xVwHcl1
	 M2zyRmKuHlCQ/9rpDBpsoaK985rwJvyGiAw11pL0l4yeKbqHPOs2jG+Rj5qIIINIukvlH
	 NSVJ65y3MPWofQ3IjRcSOSmEva0uPg0XoNLkvN5iJ1ib8b414Oe1vJ3Avd08+li8XZuhb
	 2aFoorj+Ydl0qVe5kcGNT5dE0gtdvxURPGq5BHvq+FUhDdCtUWPYELlxO+4nUa33wQPbx
	 itArqGXob8k1HhndfXYhRUBgliodbXRRLAEJ8nqRGnMONTZIB3r/xShN4j4uKJXS/EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658646;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:Cc:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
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
	bh=1vDvG9lbxoiTaizdKUy0AAEmYrKG8Ktiu7+SvN2lQxo=;
	b=CsX2vVg/yru5W0Ln3Js4Sdo6LaBMxf0ht6KS1ByeBsmhrrXh2345EQ+HFdgrUzyFzOZc
	 87SpEQneqUliK4nnJg1Zyf1Xy972wdzapG/Oh49odNnlTak4MGKIEOrqri5zu1Dh7yctH
	 QKXyI61yssL1gO68oVQg/BbMF9A45atZmxYFqncodf/VjoasvDOVzE0VoTlw6VCWF9kAd
	 EWbB+zZ6TvTsXYjxBWzB8OXpKrGi6Tl0nOtpkMWaRAWFeMpKlONPMiAetpvBo1b9SWoN3
	 hV+fDODS4OzXcwAk4h8wt52e/nZa8N+VQj8JlfSWW7kZncP0Ge3fXqZ5Fn+R+jg10Qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=S4OMKyDJ;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=yvFX9H6Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
Received: from esa1.hgst.iphmx.com (esa1.hgst.iphmx.com [68.232.141.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3542606A31F
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 15:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3542606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=S4OMKyDJ;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=yvFX9H6Y
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796658645; x=1828194645;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=1vDvG9lbxoiTaizdKUy0AAEmYrKG8Ktiu7+SvN2lQxo=;
  b=S4OMKyDJIvRbHR2hH5eiEn4MwrRVZPCjwv2P4RmGt5BQOI4MQaw62zkX
   WPDWsXd7934XlCcrvMTvpeJXxdaw9Ag19bj7MhYQSkEp7oIN6SwAk5uM+
   wo3lVs9GNWTra07wcqwcwN+DqSxyJAGychUHQIHV0GEPKToRV+d+vAznS
   tfmVrfyeD8h17YDUADLASKJObIHmUbqbK0DZB9BuxaOehK+qeKn9mXAC/
   b+WL/CUDrZFEUVcvFsgZ8q8KFahUljjoeaLVFDZFH/TnwRo1wuugkX5gH
   I9EG+TxvSdD8cpFMdLgOFdqrCZCxLqRRJ3vrT5gVS9zDfjIIfQkt3N+6/
   Q==;
X-CSE-ConnectionGUID: FwsHJFRxS4i5yY9i8k07jQ==
X-CSE-MsgGUID: 16NRgy98QyaVO5CZlCnQkA==
X-IronPort-AV: E=Sophos;i="6.29,84,1794844800"; 
   d="scan'208";a="162660615"
Received: from mail-westusazon11012010.outbound.protection.outlook.com (HELO SJ2PR03CU001.outbound.protection.outlook.com) ([52.101.43.10])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 23:50:45 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mWp7tA6P3xvOr6APtcov3qM+k1qRx+OvcY3Kt2LtoEFEx36VVVzydiL7MwQMOFI0ktnytQ7BVfHDbacwtV2xLiWAfPDdj1895q1yr4RDw7VMj2H9wCPI0PeBvWD6DWCmAvp3wE1x0qicL8rMB0AfWBDmdaKiTzq4FBJtjGzzZRsHFysapQPFFV29W9YIZFeHUt9K/9Zw9wxy0/donUhKXCZg8LUxeVdwnmLTnkAAZO+7KkJU1+dKV5H+QY7CkJUy38IUdpklwihpd6NSQ+a3OpD/5lt0IDobUy2WNQX+hFOUjwMCff52z6JVfU8EJzADkKcKFG3p078yOLBoryveUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1vDvG9lbxoiTaizdKUy0AAEmYrKG8Ktiu7+SvN2lQxo=;
 b=Dpk889mE2bSu+4UoJGbcGL6zkquVnWqGIjP+Abul64EKzBTf96qsWAfNPcjFg8+6+uOZh8LwmZk7BTYg3aCd3IN2aFR2wvzvZG0Xw5eUt8JhQmJfmX2NADJMvPLFcrlKPRQ1ErSdKN9OnN96Kl4Wg6ajtswvqFigsieV+5BvTWyvCAveI5moYozH3zkIkwfeGr68Lsw2R/LcM54T+A8cdpC/U2Gqd82MWL60x8NDsw8CJYDa79TFj3VLRsOKUZ1BukEErEcUXaqJA9dl03FaMMgzwTEiMNDKJQvnLloPjMN3ebshNIKPNxpB9d/Mr3I2CjueZZegnnh72J7oYVuyVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1vDvG9lbxoiTaizdKUy0AAEmYrKG8Ktiu7+SvN2lQxo=;
 b=yvFX9H6Y9ES9R9jWsDAcbI8KcZlbGa368pVGpsABqEWlhurStdOfVEz8MPAJOgGvpH4WACQmsOeduPe95IRcrUiEvY+NbHh2OugCUJdiQnf8GXOpfJVXjC+RKPhtnOP3jMbhG6UCVTPWF9287l+ZRwz0o4HlEZtsnKo5HhgQcRo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by SJ2PR04MB8988.namprd04.prod.outlook.com (2603:10b6:a03:55c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:50:41 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:50:41 +0000
Message-ID: <27ea67d2-e4aa-4ab6-b2b6-db83ce78bf08@wdc.com>
Date: Mon, 7 Dec 2026 16:50:36 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] btrfs: zoned: don't rewind alloc_offset past a later
 allocation
To: Miroslav Cimerman <mc@raidlab.org>, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Josef Bacik <josef@toxicpanda.com>, Naohiro Aota <naohiro.aota@wdc.com>
References: <20261130163800.175298-1-mc@raidlab.org>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <20261130163800.175298-1-mc@raidlab.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0053.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:93::6) To SA6PR04MB9447.namprd04.prod.outlook.com
 (2603:10b6:806:436::21)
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|SJ2PR04MB8988:EE_
X-MS-Office365-Filtering-Correlation-Id: e9e20af9-2a16-4aa8-4441-08df5479d895
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|376014|19092799006|23010399003|366016|1800799024|11063799006|22082099003|18002099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	cX6FWQxlypyI9PMnhFGtY9Ds6pPUep+4xv4GHtnhr+1HECffnIshdTlFWJTLqlWji1nmObhAqLh4HvPYEusmLlSlzhECm4SkaLXHJqAPUKXMmHs7XUYBcT8v1Trffi/3MEgKQQpO4MXDvk1XLneauYy9C98rScTMmoPTSK8pt/fuqP2hJYjASNzZTFcBAGu43zKnmX217tDpK1De4Qdd71tYu7wkHNMx0RH8dyeIp/ZpETAOzkO4otqi3NYM/1Hh7k0uvG6w7KPPpW99VB7pNNPC+FWzGESwsHdpgubnGvOqQMGuoTJCW2zvbCdgxqg/LybAAhw85etGgjghbfTB+/C75FABpHZH8U3CmEsOk/nmSiAX+utUFB0sDE74/kwE4NTZpKTMMwCxHxDzTjSmC8TyYnfd7DPG4lKQGi1g68vMkG/VE9SaWjZj2SfkvPSNr2nUWtyVNo7k6lGROL7Ak2Y1gTjeaV1AUdJO7uKdeZhq4pjMbAr10NRrM23KlFXQKjkirdCHRvfjGk6RArG5zwyiVIJhXHOHPe6Mf8mCWa9K7ClrlS3txQUmKceJpM8b8IVr1a5CwekMpqBxMUITByZS/7vBrjwU/aoTaAFfkvMP4Q79IWVWlTWUvirgraK/drdB/i/zPx6oDtm3BNKnHaiN6eYAEpsz9giviVoxRDc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(19092799006)(23010399003)(366016)(1800799024)(11063799006)(22082099003)(18002099003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a3NrVVlpbjJTNzE5U2xEZXozR1AvY3FLeHpadnRkdXJXdU9PNGl3SVZqMyt1?=
 =?utf-8?B?Rlg0YTQ3SVN6WFpHeDVjb3E3RkQ1U3MvS1VQNXRPOU1BYjJMUngvTTNQZG9h?=
 =?utf-8?B?ZWs0d0NQWjhSZjhlNE1JUlBBQUozMjg1UXIvNFZuRjF5cGtmZW5YbXBWM1NZ?=
 =?utf-8?B?enlETndXRTdDMUpnVDBmS3BjSTF2eXo2TzVMa3o1VmlzelhyWEZod2hKTW9K?=
 =?utf-8?B?T0wyYmh2N1pHbmpCMkorajNZeEhZRmdwQkpXOVRxbVNFQU9kVC9sR1B4UC9J?=
 =?utf-8?B?b21KSjE5QWtvczE5M1VGejVxYjJ2cGw1dUVUaUtWNFY2bllVeTVGb0U1Q04z?=
 =?utf-8?B?MUU3Yi9IZTlIM2ZEakRnRDNaR1FBZjRlcTdQQTdnNkEwc1l2bDhKREZNRzNl?=
 =?utf-8?B?bkg5aHA0ajFBTDVkV0ZENHNMSjIrMHBRS3VnZHFCY3FtcFkvdXVDUEF2L3BP?=
 =?utf-8?B?S2x0N3dnanJRZVFKZitRVWp1SFNGamdFYTJ4WlRiU2s4cmgzTUNjWWxhMHNK?=
 =?utf-8?B?aXQ0anYvUzZ6R0x2U1VNNWdNTXpmazVQbm1uOWlXSHorR0Y5eHNuSXpQeU16?=
 =?utf-8?B?WHl5WElXcUJJcjJOMjF4ZXcrZXpwb0xFL2trT25MTGNqWEV6NExGczhVTlBG?=
 =?utf-8?B?RHBvSWhmSGJNWFdjN3Ura3F2ZWtyZzJ0Y2Z2U0pIckJZcmE0OUhpVjRhaDhR?=
 =?utf-8?B?WlRqTW5BWEFXVys2Q2l4bE5jQkN2UW1lRnQ4STR2U2dyTlZVMy83cmkydFln?=
 =?utf-8?B?cHhPdzRodVIzSzNmYmVOYjAwejAxYjZsekJLeC8xK2V3cWt6ZldBWjArRTcz?=
 =?utf-8?B?bnJpZ3RlQXNqMlJJbjJrVUt5SkxJRmRwRmg5U052OTcwNVJxL0szeHZsRWJ0?=
 =?utf-8?B?dW02bW1VZlpwQnBzVi9PamdmSGZ3QSs3eHhVd2ZiekduakxCbGVKZnAwRGMy?=
 =?utf-8?B?NWpaYk1uOHZZZm12WVhDa0ZLMGIzMzNncTUvQ05Pd2I2THhPUDJsTy9rVlRH?=
 =?utf-8?B?TXgydkt4T0wzbEM1WGl0UjNqbWhvNk5sRTQyQUNNYS9yUW1PdjlNU1A3VVhq?=
 =?utf-8?B?a0pncVB6N1JwVHZIT09sTnRlVlU4VDEwVzhXOUJCdUFwWHpEcEIwUkh3TzJW?=
 =?utf-8?B?aEtSWEErN3BmRVNNdG9wN0JOcHB1MTA1bmtwOE5nQnFPZ0lVOG0rRi9xbzJC?=
 =?utf-8?B?K1lOSEFxK2ZCOVRmb0NrNHRqR0xnTDUxUmZtSEFhT3YwQThLN1NXZjFtcXJB?=
 =?utf-8?B?RzV6c1ZUQWNxbFAwVWxQSkNHZHZWdGtpQUhDclk4WVdNM3ExaStoZEtJeFpz?=
 =?utf-8?B?NUw4dTFpclV6djVzNHdrTC8wSTNmWWlYN0RJcS9BY0ZsUWIrT25pT1FrbG9U?=
 =?utf-8?B?ak1VdSsrWHFSMGNHVmpPemEwZzE0Z1hnTi9PdVplNUJNRjc4OVprdXJDNkJY?=
 =?utf-8?B?QjlpbG1VZnZndzAyUi9SYmljeDhESjdvNlNkeHoxWkpGUFBJWFlTaVpKUWt4?=
 =?utf-8?B?YkczRHQzMUJ3WThkWjU0ajRtaFZ3KzV1L3h2STlJNS8vVVFDNXhIS2xuQ09w?=
 =?utf-8?B?cUhNanRlbFZINktHbjJ5ZWtZQUNEZ0w5NENNeVZmejAycmhPcmNTVk1Za003?=
 =?utf-8?B?bjRRM1BwRTVWbzh2c21UV09PVUtEMWdwMXErK1R4bU15ZGxEZkJqdXNjNStp?=
 =?utf-8?B?ZldIVWxUcTY5SmxGN2M3UXU0dzRqam1BeFZabzZxUkRMVEJBYllCdmlvYjBh?=
 =?utf-8?B?cmRZZ0Rxa0w4NVJqcDV5UkJXMkZBT2RxZUlLVjhrWVhmcVRDb2dKTmEyNExU?=
 =?utf-8?B?Ti81TnFIeG0rcmx4VzRxNy8waXh3VE0xUGVNSU9LUjIzZEljTFBtR2k3N2xN?=
 =?utf-8?B?S1hEd3dhY2dkYndmSll0c0tBL3VuVkhWZ1ZMS0tYNXR4bnUyQ0xsb1B4Y0xZ?=
 =?utf-8?B?WU56YjhUeGxWcmhwMXFaTmhCU0RBcStQL2JxTUNjUVlPYW1vUVoyaDZWM1BP?=
 =?utf-8?B?T2V0aFpDVXBxcUlmNUk4Z3c5N05jVmlQVjUvYyszNXdyME4wcjFxRnI4a3lB?=
 =?utf-8?B?Q250ZXZyQkl3QXY4TmZQcG8rUnB0bXF3cjhlZHZLU2wvNjM4MmZyU0VOaWxX?=
 =?utf-8?B?TE8ybEdranhJUXhFTGduOURvS3B5eE52QjYrajRFSTNxaTJkSmdwQjkzNTV0?=
 =?utf-8?B?MFpEczNuZUJzaGhwZjE1UENiL1hYTDZVQ01MMGpjRzc3d2NOQkxyQkZVY254?=
 =?utf-8?B?RGVKWG1nOU1VUzJ0S3VnUFNKb3lmQkgwbW9kWTNQRG1BYlVkTHp6MFVqWFRI?=
 =?utf-8?B?b1pGWXZ4RkNCV1BvSExpem13UWNOSmZjZUR6UlJpTUtKamRsSkdCeE9COVU0?=
 =?utf-8?Q?sskur/GahzCmviDjcWT4CTu/SBiUUFoY85ix1wi9r8mR7?=
X-MS-Exchange-AntiSpam-MessageData-1: mc8QlAKSV5NbfOIHT8CEISakhRrLGXaiko8=
X-Exchange-RoutingPolicyChecked:
	lE12ob06A/mpp8UnrjH1aSr6G/X2NHVpfsSXF5vwXybA1Bg0dP07zcIGzy/AWr02mvo8Mq+pBsR0nZblAfh8qXEgW7tzZTZiVtifML7KpH2Xk2qYmQrCdnva5RrMXcz3Jf1CREIxnaBjLQ1vK9mKXcIn0FjiBJ+nxkipfuOnpjr50Qt5rl8QdCAX9skW9S4G7+bagza29ImYAtDIjP+8gPlXUIvIsVGH+IxYdjc1+3mnrT/85yXno3vecdTRTUdZt+pTBQyxtf0HQbORbuDdOxYDhAulf7I0IDJBdefVX3IhWuVBFlXyGUKsgxSlzVb9VUZzrqiEuHesBmMgjwmRkg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	eifcZsR1zLgL99H7ipTRbWEuIvCg0mYTlp+Tsdhbk46VHu7RkDMAFibxK7pxoHfBlDxy8oT2pAZAXuJtZ7rQk71K34Ds+qLP3OX5+n8hk0rFj1ZCw1H91MKze5EG7uZmN7BbeJuQjE0AQQLFai95kIXx9SZ3pOJ8ES8tig4WHwvRmkn7MLYu/XHh4FNr1jj5/G6u7HVf949sozWxj0hFYVafD90b3bfzRY79UxZc1gEBKeoVB4DkDEKRdWL+DexqGyyup/eCZiXbJBHmRX0QosKQLthmcdtRmzSxEpmO8cZgoK5cMzSD1dM/5ij4nOgOuS7GA7cNXzR+fC2fGihL2V3MlTZsd6NJmpsWs5pOeGRcf/D8FBYi0tnQ8bBwa9nvomPyE6adKTaCMB094s823X66EbVphU7XYh9ajoYmXzr0LAOl8Xtj2TE4gl26/+aX6kTxDpLsMCqB+s7s6cv/fODlFrqFH1uwEKq0Y1GqDqxt7SVPdBS6WoaqZQHFt18qh8/xU7zwIF1m2BnMpmCShG517slWrVY3PWoTdEGbcBKbTJ7z9gKs+R0eocws+qIuvoYIgqFa7XzJipz/m2X1AqbV8+3sN9ol+oKJQBLDK7viboTsf1w78cFyERrLiDv+
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e9e20af9-2a16-4aa8-4441-08df5479d895
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:50:41.2361
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vBh/vTnL+OD/RitLiTZJ2YVzBMDHkwC/dOCoXCGV+iizqlarKrNUlLnn+0jZX9+oFBpfBPam9w/ZAM36xAf+/scvQdFVhQzoWfyqQugAhVo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR04MB8988

Looks good,
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

Sorry it took me so long to look into it.
