Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796027631;
	b=VeUzfxcjcymSl+mFT1vh1lExWq0/n2qTQmxV6tNl3hWHe1VN2i0TEQGG3lxYOjfk7EHs
	 FQzduXXDug0VbgQv+jMdCLaGhSLla12Fs1Th8tfvBUirpEaBjs2358VqUM3+cc4ZCbApZ
	 r4M6o0kAmUqfPrpdgcgeynRuf+c7Y4Fw1z9NQgwVFH5hCJtxj3rlNIaemb9RHh00ye6jF
	 CbMIudwzBalbEA+paO7plYZyVxppFaKka8911if98zewtalNCyT60srxzIsPHN711hihu
	 lCcY7hYWvrRBo+RBq8BV0QHACUPZAPiaQ8j3AYWsyr7pZrQcOLsRnxgSg2/bnV95kUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027631;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:Cc:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:WDCIPOUTBOUND:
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
	bh=r5wA2ctAsXbHRcnipsc7RI4Y3XwpYz2lGtOj/WHjJSU=;
	b=pF/1CW0o6VaRSr15KLleZgtvoy5B9BDbao4KS9fJiwLThURVhSWN68DELKoREKUwPfPt
	 VUoQHb53042Lirqu1TXbQkMdOyH8mYbDDW1CmzcCPCWTRHB5OYOCJAWpZiZIsr6jIeW3a
	 dOAgz0HGSO8WBSd0+OWDJpa/2/GK04SIItwDOd37hGaNZsb7qbdOYkOLCoo8hzYIBR1tu
	 QNr89W6qANi89WXJpqDpEjhCenneBGOZiANwdLolWcOZdY7Z3P0Qj9tqX1ySvmkrjQSeV
	 DRsIePfJLBCDd6TXh9PEho2e1F4EGkfTS54myZOg3uObHfvIqWJb9udOhsNjGN6g4WQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=B7Xy0cIh;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=rCp+a+g7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F851606A31C
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 08:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F851606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=B7Xy0cIh;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=rCp+a+g7
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796027639; x=1827563639;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=0dEFtCeuJ30HHpIjZb8fuszbWIA+LenzyzO1y6LyPOs=;
  b=B7Xy0cIh8WG0FsfZoFvBIAwfYiTU9Gjng1PEIMM3T7Dbh7GRy/LVQoVM
   kb9O/50ZhxEIILp9uvrKaKg9t7sLonsuKVWsEBR2Q0KzooJqJ36PomfOb
   qnqjdjkY/o/Rr/Ai3YavExBquhwOCFTbiPFy3FEqAbbjCZo6GaetpGlk3
   bcfGPiImllTxUfOcmJIl2LowmoFlapKC44FL8f+RqOQ0gyFNVDHKMwq8H
   WuOvKG3RVYb+kVHQAeJIdGqVKTYKCds4lptr8jAEe4o3YkvE+t0NtZAcF
   iCR7uDOSFO28pL1/w3Lod3U9WBZw0/nK8RbIL+sAQ49EqI5Q8TVryN+X7
   w==;
X-CSE-ConnectionGUID: RUYznc5cSPSxDsNPgsW11Q==
X-CSE-MsgGUID: hemrc0GETweBPuxOQtQOOg==
X-IronPort-AV: E=Sophos;i="6.27,242,1786982400"; 
   d="scan'208";a="163068461"
Received: from mail-westus2azon11010065.outbound.protection.outlook.com (HELO CO1PR03CU002.outbound.protection.outlook.com) ([52.101.46.65])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 16:33:52 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jSdWZ8BTmGhQmzmyL7ncHSL+QXCL85KcQeRAjMxDMO+JbdfrXx00STt6G8IasIXWf+mX8P1766pLfwiYuf2QKXaSAjE8GLgdGI0qOgBn3clDhKrF7qFnXIhTaUq4V02Mt5Ns6jaZ353uGLWygESJ+f5RSEg4fiQ+ndV5edJhMevCFxs3qvFk9f/mqhmi+9uUThDCeLzFzI1Dc/SktMZaO7WaG0AHp1VlwOriLljOaxmqicJOrXad/R8TMjxU4KpPmxlFQvsr9M6dq5kcg1yV7RF+xx6mW1cDsu+3MRmEgIZyG54joCDPNL6C5VXuylzWrkERUSM6s/2bEDKO09GPQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r5wA2ctAsXbHRcnipsc7RI4Y3XwpYz2lGtOj/WHjJSU=;
 b=PioyByyP5cJotwpDuf8nIXfhh3l9Au26YGgibtzng+KHr7j7kx0qzJW5ljC4zkLOCeQ38+wOiT3EvCvPyyC5lPK9ZcUb47XFeE7/Hws0I9JpCRMGKLr48y3w9LcjjaTtVxKnH+zHKnveaT6kUNHoL33SwunhSo6f/0+4+A8oysVfqf+xGlp11Di8nYCf8JGY+7dopJrxOSFp1HkD931j02EVLFY6EEwj3s7PrdCRlZc/tj6fbe5aYWCR0EeMKFniLb1IBOt8ObU1F3HcwRlezOHRQaW4PHCsN8uGa0WcdoUxtgzww1lnkZnT5kSt3m/PZ8lhWPjIj+b8njOAASgVhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r5wA2ctAsXbHRcnipsc7RI4Y3XwpYz2lGtOj/WHjJSU=;
 b=rCp+a+g7UmeB1tYzyAJ69C9E1aLLl7p6oaNirLvIh25qOvM9lv5t0UtDsM3rczZ3R634wDX8Q56gI6ODvdqZb6jsqJY8vmXCtHNQe9nsRejFB7kqiJwV3Oc6O84G4QMNDs+9foKIUhDmmsRgC6JUbo3Z7pYXqIWlLZ2pOsHD5aE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by PH8PR04MB994420.namprd04.prod.outlook.com (2603:10b6:510:70a::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 08:33:41 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:33:40 +0000
Message-ID: <c48dbeb5-7f3e-41b8-a496-ec69b5374982@wdc.com>
Date: Mon, 30 Nov 2026 09:33:35 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/5] btrfs: zoned: allocate a new block-group per file
To: Damien Le Moal <dlemoal@kernel.org>, linux-btrfs@vger.kernel.org
Cc: Naohiro Aota <naohiro.aota@wdc.com>, Boris Burkov <boris@bur.io>,
 Filipe Manana <fdmanana@suse.com>, David Sterba <dsterba@suse.com>,
 Josef Bacik <josef@toxicpanda.com>, Christoph Hellwig <hch@lst.de>,
 Hans Holmberg <Hans.Holmberg@wdc.com>,
 Wilfred Mallawa <wilfred.opensource@gmail.com>, Qu Wenruo <wqu@suse.com>
References: <20261127150601.803290-1-johannes.thumshirn@wdc.com>
 <20261127150601.803290-4-johannes.thumshirn@wdc.com>
 <1a5f6d0d-b5d7-40a2-ab5c-48e53e90b5b7@kernel.org>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <1a5f6d0d-b5d7-40a2-ab5c-48e53e90b5b7@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0024.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1c::15) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|PH8PR04MB994420:EE_
X-MS-Office365-Filtering-Correlation-Id: 96f3313f-8406-43d1-2021-08df4ebca2ec
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|376014|19092799006|10067099003|56012099006|261026121527099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
 wXm8jI0AjCK+0e7QBc7TT7hlV8xZzIH80M5bCoE7B+t5GCwJudczU8j+yFJO9mZMHi/P6Y678c3TLSzJO/kb/1Qe4Lz7NFkVsov0fOaqE22V/6LCGm1G/qHe6u2V+HtsSQ4OJRaXzyZ9tb7U0+heVQ2crV/PHPy9qHPCDLBjynwFniMzOSQF7+j7GZWzy2ygt+q2epKUpPyNO2b0yp9CZv9aj0TKApP0Vg8DGqe4tJwsJDG6tHEqc72XXJnUDMI1lU/wnYJQ3cR/1Q/3lAjkHNTcQ/YPWHVZAUzkMR7blGZpbznqraag9AtRr1UaKimaTt8RpCVTZ/Hkqk/8eJjo59RE2qArCwPH8cqIVlqwkZ50GJUJH9xP2bsCo2iA2JJMuTUPNljXAckjd5fY55gCBxdDxVpH88Db+3gctIN2HlY1b7rfHkGDYJ7Ts2WtJWsGhwL0ryowuq4XJLCITuAsn+otoAc6e5fos7N4ouzquYYO66hesy7py9swjhJz0GiJLvYqGBrbh/wG5Pi/6yVWZeiXJKwoSWZZvj/mv11L/C6kKb3Kjcwsn53QjozFP1SGbmQhAVVJgmjU44HFWs5OWIwzKl+V8quK0l0zmUeAk9hxeNOmyR6ldfKImPIY+a/iUbXBmHqtT7aW235VA/O+IuaqFQmPfRVH1KVEr+WG7c8=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(19092799006)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?eEVkVW1VdXdHTU15L2lSVTlUbFN5Z09kdXo3UWhsS3VrK1RWU3FMNHRQcFFM?=
 =?utf-8?B?SHc3VjBlOTZrdkZ3NGFpZGVQemp4T0lsYlN4RlZwdkNLWXpSMlRtcHBjaEdm?=
 =?utf-8?B?L3VJbzJ5ZmFFM3NaeUFGUGdpUFp6c1pYRktITVpHVkYrSXZmT1F0eXNmSFA0?=
 =?utf-8?B?eG5ibTdKRUZzY0g4aCtQell0ckVMMW1xOUoxbHpkRCtXNVZFa2tReHdZanZE?=
 =?utf-8?B?NiszWFBQQ1dlOFNCZkJNTUQzV0JobGJXcmpiVkdDRXQ2WGZQVDNIRGdLbWVs?=
 =?utf-8?B?Uk9IR21WK0lXTmQrVnczanRTN2F2djQ4RXlCQ3A4SXdST3B0VWJtaklrcnp6?=
 =?utf-8?B?Y0ZmMFpIUnF2Z3N0V0V4MWRWdlpidXFZQ1lEYlJjMWVKNGdXYXdVYXYyVFRt?=
 =?utf-8?B?UnJqcTNKUGJjWDFqaXpmRUhVT1h3ekZwTFVXQzg1NmUrQ0RoUWtFNE9zRXFk?=
 =?utf-8?B?aUxFQ1BDWmJsd013YVdLZ21nMnhFazhFaXFmYmoycDIzM1dWb0FFaDZ1Rjlw?=
 =?utf-8?B?S1B1WXpoMm5TTlhtTHZEbXNPYXhDL1F6RHNWZFgrV3N3dEQyYTNNRHVBUDJ6?=
 =?utf-8?B?ejFjODFwQWZ5K3BJSXovWk1RYVVDQytHc3NGRVcxdGdMQzR5cXRPdmtCcGtm?=
 =?utf-8?B?Sk1tdDVDM09vRjNEaUpaSHJnV0tYM0ZsV1EwamkvKzhlYTBSSXN4eDJXUUgz?=
 =?utf-8?B?L3ZyNnlQMWM0QVJmamlnR2hucTlMSGNxQi9STEVrTkd5U3l3OGFWQjhjMG01?=
 =?utf-8?B?aUNhWWZDUlJFaU9rSTZnWVlJd0dpdUFmVnlRZDJNemJlZkk4d3RjVEk3MnYw?=
 =?utf-8?B?RjB5K3hQNHRtWVlYUW52cEpLZW1jbGUvdlVlaENJMXdoZG1tdzJkTXgxS0Qz?=
 =?utf-8?B?SGFOTlVGSThOcHpMbnRmb0pLN0d3YWtKZFI4UkxMNWx6OGJEcGlLTFl3bkdk?=
 =?utf-8?B?UVJ3THV5SFBoQmNTVHpzclZWTW1Od0U3TEdUUXluTlFQK2d0N0RkTW05R2F0?=
 =?utf-8?B?TkducmtlTTJHRW5PcW5WOXFRN2grZElQSXNTaXlyOEgyN1I5MVo2SDhKMkRl?=
 =?utf-8?B?UlNzdUkzNWxPOEZjOWNrbmJTN0xheStlYytzR3pNWGYzQUE2dXpXbTV3c1BP?=
 =?utf-8?B?cFRDelhnQkZDMUVjaStZc1lXYzBkdjNHVUlsS29aWFFENEFXNDdnZFBOMWRw?=
 =?utf-8?B?YXZGbWhINC9SbEpCY0N5cUtHdkpMQ1JFTGhDZmVLWndpOUZtTVovejVBSUMv?=
 =?utf-8?B?QnBVamEzR3JXRmdWMHlPRlh0U0JaVElCRzErZU5qRkxCYUJ0OVRqT3R4eXZw?=
 =?utf-8?B?Z3NpU0R6UkM5V2tmK2dvL3JvbkpGTjdSL0lFY0V6VTJGYUJsWGRKUlp0WUlB?=
 =?utf-8?B?UFhreGo1aEFSdlJrTjhSK2tpbEhIUUF5K0NWWllDVHJWaDlYWk1FUlJZVFps?=
 =?utf-8?B?cjJIWkRVZTR6enV1NDN1ajQ2T3ZyTW9ldmh5OEtWN0MzT0dKU0oyNG5udWx6?=
 =?utf-8?B?NUJCZ0NzNGZyb1ZlZ1dpb2NIclZvYmpMVjBrcjRiMkZJdk1lRndUTFRGTVlw?=
 =?utf-8?B?Q3FvekcvZ01XV2tXamNvcnNQdEFGWlg3MHV1VklpUW5VQ0tQVVhETkNnTC9Q?=
 =?utf-8?B?ejNBVGJCRy9pNDYzbUZKOGU2Tml4VnpEdmxkWUdSOWpZSmdLcW1QeUl3eFUw?=
 =?utf-8?B?aDBjeFhpa2QyWEhoRlo0WGs3SzFCZjBoL3N0T3JJdlRuL3VkZHdiNU9TWHF5?=
 =?utf-8?B?RlI5RW9LQWNMZDFKTXFpckFnYzI3VVk2U05NeU9oMW1CTVp5Q2hwYXZVU0x4?=
 =?utf-8?B?LzczaVdvUmNGQXltRWtBdHZmQXRuNU1vTnQydTE0azRsK0xYbTczeSthYjc0?=
 =?utf-8?B?dldpdjAwOXZBZHVWMFRoS2pvSUFyNEMraEl2bGVHbkEwZmN5Sms5WGxiZ2J6?=
 =?utf-8?B?QVpHdnI3eWExZnJKTFNaSVlhVkpvbWx6RlhpQjBsdTJKQmt2N1JqaVpuMW91?=
 =?utf-8?B?UlNIbFNaelhaM3ZVS0luRDgvajRLZUZMeFBYZlFua1pQeDJCSnF5MGpGYVZx?=
 =?utf-8?B?TG92S3gwNW54UW9ZWUtMU2ttenczemZrREpFV1lNS2FobXBBUGRMOENpYW1U?=
 =?utf-8?B?OEhuME5HcGM2OXkxQjZMdGF2YWxIdXZRYlEyMThmeXE4VUdOYVR4YklTV0Q0?=
 =?utf-8?B?L0swdW83NDAxQjJNR1hwYUdNWEMvMm5TNGdRcysxOWh5VitNVE9YaGI2N3Yv?=
 =?utf-8?B?dzNGVjd3Qk1LanEwa3JheDBydFVZYk5LeC9uREJ3eXMwN2dIeTBnQzRtSG9v?=
 =?utf-8?B?NFZocVhKS0tURFV2Z3FPTVV2N2d3WDhJYUxPT0I1THAzUlhhMEZaZk1LbllL?=
 =?utf-8?Q?8Lre34Na6OPHC8hSdkUuDQR5uQFhdBdrUcdpT8hWKH45N?=
X-MS-Exchange-AntiSpam-MessageData-1: AqzoZUWa9ddnYKIqu8igrupzCXwxjTRNIEM=
X-Exchange-RoutingPolicyChecked:
	KADBf1lDb/V0SC5N7N/j78dY346dCxZgzi+pdERSa/pa3fEglEtFFvUjsE/8bFbUK00fZzxLmbkYkw16c1rRtWawna4mDMqhoeOgq4RF7eX9klkvLvqJAFI393RU/lO+xlN2R1MtR5YBb4G5+R4ZwU5dahnEYh2G1iWQq40iKjXHeFcp0Y2WtNxkuNvHAhNDrnXggkiBFYOinJKOXPMJD/UmlmRIS7/afEGZkBnfooAKluHKIaiiE2EPckBU8344/Ur/teQz0DSXeHUBxpY6wdM77S/3M3TzoPuIk7PgFZe2dNLm1Gqpx82oOKG0ZDWBGin+lpOJRtyn2SJ/hSsSZA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	25B7LkINcCUBavRXtyl2RoK6RC4IfPp+g+qh44poOMtjuWowZm1zKAedjG+N7bicuISbh/j39OMXvTmD6qL637AvW/hW2XTsa3wlliSf6blrLF6GzO7Bl/1Ho607bYPODxGiNic2KGWb3WSUhuDSTrL+N3hok99bdwjUOTUQ7N9/PIrXxCryHG8SDKOfnRGgdFBBd9w+nYzTjpVlkn9blpUm+zz6BcvUEEeEraKEWaVPPnzLEg14cYdUCvXExOQvmBsFZZpVz9RM6X4LHqtQbIl/+rGd2YkY31hCn+s3uUcVo3E/2LNksVmFgptuAHjv7CiDApxGB7fmiDEGb6IahkVPJ2PSvf0KthC2BNqxZzamErm0osnK4h/J0eTBWaPyFqSPW4wgeHuo0uRmp80fB6TeTWKvRCXIBD3TCcXmzfrm9fk28vE5t0bhGCwA8yEchOsixUuvlfxW8H3ZUUGnMAPf4i8wd1+9wKgXqlhlKA49uFWgcY6Dib/7bvbUVI9tK+8zc3dJoLBQbcWhSh3snWQCKEmD80u12myUnIM4t8MqdZsOD0Q4Tbrnjhk77W3r2uSIEnu/DZ0GpVTsrM1UAO5QKVllaQb45c+mIf+sdYNILoWwBBOCTbvEjXDMyN+8
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 96f3313f-8406-43d1-2021-08df4ebca2ec
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:33:40.6656
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YCSn6854pI2rjfe8BGsfSRZx2PZpjmWB1QbivEahGTrGBtyFEXSUBe2UlG/9WRSRO/mkz739Rb1jK9F4tz9C/9ui4ZJCFFDGBQnHODSXCdU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR04MB994420

On 30.11.26 05:57, Damien Le Moal wrote:
> On 11/28/26 00:05, Johannes Thumshirn wrote:
>> On zoned filesystems all data writers share the first active block-group
>> with free space, so extents of parallel writers interleave. This is
>> causing high fragmentation in the filesystem, that also potentially
>> increases the need for garbage collection.
>>
>> If the allocation hint doesn't hit an active block-group with enough
>> space, e.g. for a new file or after its block-group filled up, and an
>> active zone can be spared, allocate from an empty block-group instead.
>> If no zone can be spared, spread allocations round-robin over the active
>> block-groups. Never finish a zone for this.
>>
>> On an expample null_blk device with 64M zones, max 12 active zones this
>> results in:
>>
>> Test                          files/zone   extents/file
>> 5 parallel O_DIRECT writers   5.0 -> 1.09  966 -> 74
>> 4 files appended round-robin  4.0 -> 1.0   192 -> 3
>>
>> Buffered parallel writers improve less (4.45 -> 3.09 files per zone):
>> block-groups with a leftover smaller than the next allocation keep their
>> active zone.
>>
>> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
> 
> Looks good, modulo the nit below.
> With that corrected,
> 
> Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
> 
>> +	if (ffe_ctl->want_new_bg) {
>> +		if (btrfs_can_spare_active_zone(fs_info, ffe_ctl->flags))
>> +			return 0;
>> +		else
> 
> Drop the else please.
> 
>> +			return 1;
>> +	}
>> +
> 
> 

I've changed it to:

diff --git a/fs/btrfs/extent-tree.c b/fs/btrfs/extent-tree.c
index 26f159b293f6..d80b28eef385 100644
--- a/fs/btrfs/extent-tree.c
+++ b/fs/btrfs/extent-tree.c
@@ -4266,12 +4266,8 @@ static int can_allocate_chunk_zoned(struct 
btrfs_fs_info *fs_info,
         if (!(ffe_ctl->flags & BTRFS_BLOCK_GROUP_DATA))
                 return 0;

-       if (ffe_ctl->want_new_bg) {
-               if (btrfs_can_spare_active_zone(fs_info, ffe_ctl->flags))
-                       return 0;
-               else
-                       return 1;
-       }
+       if (ffe_ctl->want_new_bg)
+               return !btrfs_can_spare_active_zone(fs_info, 
ffe_ctl->flags);

         /* If we can activate new zone, just allocate a chunk and use it */
         if (btrfs_can_activate_zone(fs_info->fs_devices, ffe_ctl->flags))
