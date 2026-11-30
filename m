Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034440;
	b=miDQ51iD8cG7TynyjC6HzDJ+bZCAXjQscY/ELeInW9whZmaUj4uL16/ahuZgSySOBVoz
	 YzkHiCaKVWjS245+AxvitYP0Y7/rFbTZzdGa4zk9rz0c9X5e5wXUOBjINeu7Oq8qK70XX
	 eEHzmIfo6XhUFqhkU8VD5EKTUHMML+DCJLqUCPlXiw4Muz2wQ3dAWV7GDJHc3HYtut9+t
	 Pogpfi7MDTjt8HK309bcxNe/Ob0ZaCvbt4fjxwW8qD3rCbBCJ5Ycodzk8y+XUtey3GLKX
	 tq5t5q/IZOuwlcskrfTvRJZr+geIpaUoEef1P70b9UK3ahSo0D9rRblO7U/6EobSsbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034440;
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
	bh=ZeDZHH7FUPN89viPeNW9jImGDNi4Ltaa8OtaEeVp9AA=;
	b=SfYctkPitayUTlA98vFcnj8xfxkex8+87YzPjBiOPxnqanvICx8VV/O/cv6xYYK5ham4
	 JEQu/QjE4bt3dxi92g9eZrTV6wxCcSLM7pwbkLkQaR+r4zzVW635BhZU4sbCd++EgWGtC
	 8Mz9YQJO32F8c7IGzeV24SZmCBOWY+yb+Mwop4sCQVTZeb4VFdZgTTB8Nnpwtn1W1wJ61
	 43Tib8n2MgBDRKiVWKChijz0cKQxXZoD+PKkssL88QBsBTsKuPkmsdd8xC51dJYi2XFz6
	 HZ9/ayLEY4vTMmeLT4D98nlQLusneChohmW0/o+amHhNoN2myDmAd1Pv7UvUh9gWLBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=McuVLANm;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=X8SUDsxM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAE0606A31C;
	Mon, 30 Nov 2026 10:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBAE0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=McuVLANm;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=X8SUDsxM
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796034440; x=1827570440;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ZeDZHH7FUPN89viPeNW9jImGDNi4Ltaa8OtaEeVp9AA=;
  b=McuVLANmaBTXEzFMsxtx6ftUhMf4Yv2xvfYGZsAWI1BYYl3ag6hF3jSq
   1crtuyZwx4Yr6goFyHzxIFbdeei6Gg5rpT+TPlY4p857hvjlKQfNbUgWg
   cHQJfHhOl+Oq8gEbmzyYCgD4HBbtOFyspa8SdKisSNfQLQ/GK0GEzVY1x
   YNQY2CT6iKCRLT3Wol9O7cU0yIDMiJAryLIy5Bye/a8Zqwxmj8iVtkvO7
   0xYNUXBCIAI5KDuuePeLwgpQKbbjEh/ZCv4jrEIHan/CZUqAY6gFk2bVk
   BzuYTJ2An4/BJVw1NMZwFX3J73colQ0eAgEWIQ5wUuNmjgjR8O66Ez4OF
   Q==;
X-CSE-ConnectionGUID: 3XpQolf9RtuF1h4KUOmfUA==
X-CSE-MsgGUID: tbkzNl09SN6DUT2oM99x1Q==
X-IronPort-AV: E=Sophos;i="6.27,242,1786982400"; 
   d="scan'208";a="157847397"
Received: from mail-eastusazon11012033.outbound.protection.outlook.com (HELO BL0PR03CU003.outbound.protection.outlook.com) ([52.101.53.33])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 18:27:13 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kgC3bpy+YrLoacutqUuGS4KZp+wKecwi3TwHxQlLV/fttLBYm+anIVZO5Ui5cSU7Qzf0fltgEp+UXuhT+nRU8Xl8KVxwZfejT1R7SJjF7N4LoK9l/P0xX7xxwD9gxN5OHdA414/e3LdfVpMZlqmCFeO6eSj/VxxfOAoxcq4r94hIAAlz/tWVpjc40rxbE2tLwXDglBC6cJdRJKOh6gZ3nEpxd7odcCr3J/HGmxQITpXFH3r/HOCh7O4hWIFUgaQp1JDWPRuzVx5mA/PHApy+n2gT6YFiBl8OUkZLpvPmJOIuK3F4/xv6E3wyUgzitiWqM8Gy75VO/yQVjVnCh6IpKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZeDZHH7FUPN89viPeNW9jImGDNi4Ltaa8OtaEeVp9AA=;
 b=Q0c8aFf8J0LSmGTxmdOhOgx8KFQ2Jy7iZDFlbRa5+2jsDIVv1SX+YlQNBDrDiUbjHo6s/lvSnFUoXWdT9RL+dsrHL8k9BYgty4xTjBot5zmYPlnNdytOf8WJRpDKjQxV4J7wf9iVdDnRElGT/b4n9HelpIgwOCjXjgFyBmOYGFOGskuuzFofwPvUUMlHU2LllRYW49BwBm8fFVGqYvwh+JdLeyn8MRa6UvTgpV5qR1M8Sgz+WcASYE6FDn6Kxv33hecDU7g6deR3UdCVqIz//JWdWGkOYB4wFsesl59+v0TOyUVsvtas+0XJMtY8YRL3oG8ZnzwLfExxwu5SDvLi4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZeDZHH7FUPN89viPeNW9jImGDNi4Ltaa8OtaEeVp9AA=;
 b=X8SUDsxMTKgKuP/C/8i90zJxZc+Kll0Xe14QixoPziocR6hHleA8I8ob/qT4qStKfYPOxu7jBsb9UhI0hx1tZE6g/NaJnt0bW0iHlNh09rvJ42T3KSBPv+Ku9PsRzVziPuuZtPBUKTL3Ut20qQxFqVLZ0DdI6Cx4Wmf6asB20yA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by PH0PR04MB7788.namprd04.prod.outlook.com (2603:10b6:510:e4::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:27:09 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:27:09 +0000
Message-ID: <78aa9b15-7e26-4481-8c2f-77834137c5af@wdc.com>
Date: Mon, 30 Nov 2026 11:27:05 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] btrfs: zoned: wait for zone finish works at
 unmount
To: Miroslav Cimerman <mc@raidlab.org>, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Naohiro Aota <naohiro.aota@wdc.com>, Qu Wenruo <wqu@suse.com>,
 linux-kernel@vger.kernel.org
References: <20261129235226.459661-1-mc@raidlab.org>
 <20261129235226.459661-3-mc@raidlab.org>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <20261129235226.459661-3-mc@raidlab.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0289.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e7::18) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|PH0PR04MB7788:EE_
X-MS-Office365-Filtering-Correlation-Id: 90183505-2618-43f0-c23f-08df4ecc7d27
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|10070799003|19092799006|1800799024|366016|376014|4143699003|22082099003|18002099003|10067099003|56012099006|11063799006|261022075727099003;
X-Microsoft-Antispam-Message-Info:
 VqU5F5GzthtFPdt760Ryz6rm1zQHR0UTyYZRQ7hxo32uAWd9mX0lPYwO49RNP1GZ2V+oXjohGKdEEAnKI+crrz2s81qrB/A+m4SscfpTT+Wzf7sSWqT4UYxlaFm5fV4OIZdUlyuTKOZEW8258nSowhU8DFlOQ9iuRsRZitMQ0WQTaX4wSh+auUtgjjhlUzfHPlWoneXqiedlMXpOz/AYORSl1m9UJcPfFhu6Io5G5w9kMM1ZWiMhcXLvKniu6x4ZvenszoRZezgoNio+pcslp+iB2V9v18JtjQiKvnWU5+zFkBYax8Ic6AjLGwtt3OvPdsYc1FSSeDTrdNPmT3g/E84YrvPKcYKIq3UgRaOg0ORM+PL+M5GRZw4ch0woNaIvo7RrZUoqhcSxBxaNsI6rQhjBNzIhJRiZgpyA0VvYufMjl1ImeON+1VXqw+evHda3VIXQdRzH5K949haczp2USZJnyTsFtEoEhxxHihC8ooB9wc/xLFpEwpR2k7kkh7lZ8GBe1cfCFARz6eFc09rC1csS7ot97VXrCkcx25a949G8csoohaQ2u7TI/UAHEHPKV/xwnkwsvVK3mEuZ7mYQ51T4rayjajzXZ+fRMhKVyIam494pZXp9Bapri6yr7BEt43TbNz1e6JUf6WjpmzPOenMTvqTLqAnL6n7B0AhCi/E=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(19092799006)(1800799024)(366016)(376014)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(11063799006)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?WU95YWJiaStvYlFBb1Y1eHFPcTdRM0xJeWVyU1hYQVlQMTR5RzljL2JBaXlK?=
 =?utf-8?B?dU1ocXN3TVZFQVozWDhrVTMvYlBvT0ZaVDF0UG1LSkVGNFZibVF5YU52QXFi?=
 =?utf-8?B?SnVRWDJmSFdtN0VsQUFzckZtNlNBcFU5Q0NDdGRhVnNiVC9hVGdNSkJoQmxp?=
 =?utf-8?B?TXZaK3NlcnMxazYzM1pBS0JJM01uL3VLUTNJTm4xamd2dVlxdTR4OE1pbUd3?=
 =?utf-8?B?cFVqVFloMnVYcjBiWDRaU08vdGdkNzd6R1pTQ1FkbTdZMjVuUnZVY3RaSjJq?=
 =?utf-8?B?NUtBU2E4SHNQeVNmVG1rdWVEbS84clRyZDViMVBtTUNMVGNRc0ZVWUNsdDRy?=
 =?utf-8?B?TUxUcmRGUXRWNkxtSDhhK0dqQS9qNnBVenZJT3M5RTZRWVZ5TjV5dzJIQWE0?=
 =?utf-8?B?RWJzWjlTb0NzSmg3M3kxajZaUnhvR3NiN09WT1drWkdHWVExZndwd0txUTFI?=
 =?utf-8?B?V09TbHM5K1pEVG1WNVdKdDhJVUh5UUsvTTNHMUFRWDB2MXZxMldrRUkwZ0Iz?=
 =?utf-8?B?V3UwaGNGTVQ0VnQzWW9SY0w3dFdaY2JMU0FxOU54TWJVdjBFV1JXeGplNUZn?=
 =?utf-8?B?VnJ6dXJNQmh5UFVSdllEajR4K0szYUVyK2RWZDNROVJvWElhNk1WOXBId0g2?=
 =?utf-8?B?Qk9hNUhZWmRDS1FXdjRlcnNmM0pibkp1S2JiMXVVUXlvSlhrNGw2NEhCMll6?=
 =?utf-8?B?WTFUd3Rvek8vdDJkY054eGRMM1pZZUI1dllZYmlLNnZ2V0ZnbjdFVjA5UTZH?=
 =?utf-8?B?Ry9YNVdmaGh2YzlSSUp5VWhSL0hScDc3eGZKbHZrUVZGR3F1Q2RlenZmNWFk?=
 =?utf-8?B?b012YzZKNlRxYitGUmkxYlBvTEZzc3pBRUY5cDF5Skk3Q2hQOEtZYUN2WCtj?=
 =?utf-8?B?a1k1emlNWmdOSXpoTTUxVnM0VzJOa1ZlOFJZSlhCNHN2QTM3VTVYUXEwM3FG?=
 =?utf-8?B?Qi9uZStaVDZXTkZ1RXFrbUdZMFBBNkovUjY1VGRHS1lhUE1jWkc5My9LanZX?=
 =?utf-8?B?WVlnZmFTakJyRXh5WmZCOXJOYUxRRWRTVkJoSVVuRmxkSnQzaGpaVGJtQnZ6?=
 =?utf-8?B?MnhOa2E5QVFTaGY0eTFqNmRjSVZYRkhiQmxSMk1DRjN3VmJlZklWOUo4ZFlz?=
 =?utf-8?B?b2pveU9nQlo3OFNhL0lkRkNHYmZOZlNTT0pVZTZ4YnVpSTAyWlhhNVlic2N1?=
 =?utf-8?B?VG1SYWZ3Tzh4aEtJZEFNUHljdG9GL212WkFvZStwNTRPalFnSEZ0b1BrUmxo?=
 =?utf-8?B?Nm93UFpOM1FMTGw4Z2JxbTdKZkRLNnVrYXZaVkJMenlPdkxIMi9zVEFROGtM?=
 =?utf-8?B?N29wSkRKQmxtcVZlSE9vd2NaQ2hEQStIbDNVUVBsMm5LKzVrRlVpRGhvak1O?=
 =?utf-8?B?TlRTRjhDaDRuakxLYTBHSnpEeXZ6eGdkK0FqYkg0Sjl6VDVMQ2NhYjRtM05C?=
 =?utf-8?B?bEtsSVNhZ2JUenNIVE1vYldlbVJTUjdnZW5ZQmpDR3hJOFVFRFlubWxmL1VQ?=
 =?utf-8?B?SmxkVExpNTBuQW1ZQlBZMGZ0TENoRSsrZmNyeWIvTVA4ZWVZeDZBdlp5U00r?=
 =?utf-8?B?Ly90SEpvU2ducDRjUlRNRXdlVVpXMExvUWtqTy9wUmVIK2lTVnJ0MllFeWlp?=
 =?utf-8?B?UEYwdklNNDRjRXFXTTRBWUh0UTNQWFM5eS8xdVBOQUlBaDR2dXlqWmNXUHBB?=
 =?utf-8?B?RldrN0tTVFdYaUVUbEtUbEdnVWNDeGo5NEZFWE1pbzdjWThGTksvMHgzMy82?=
 =?utf-8?B?S3JPaDZnTk1vR3RtZ2VHOEFLd2FZVTZjWXJhYlh0NzNUS2Q4ZWEzTE12N1Jq?=
 =?utf-8?B?aXpSaU9IZHp2RlRXZ1Uxc1dBVEJkODdBV3ZuNzViUEEwc2U1akNaUUxzTC9q?=
 =?utf-8?B?d1I5NkwvcWxZalJ4ZnNIMmxjdy90NjZsWDYwSFl0Ty92em5uQkRmdDdBSlVY?=
 =?utf-8?B?WkUzN2dtR3JNR3puQXFzczN5Wld6NFFtek82M1NXVEJobmpuZ2Exay9ObUNR?=
 =?utf-8?B?K0ZyRENRMnNmeFFPZ1hwcGsrejltbmZZT0lXVi9ZM2VLOVdhQi9tdDFidk56?=
 =?utf-8?B?MDJ4TWZmTy9OdGU4dnRBaHlheG4zL3lpU2JBTlhLbE9wWEM1b3N0cFgzOStk?=
 =?utf-8?B?QTVPZmdIeUZJZGw4bGR6KzB0d2lIOFNiNEt6K2RRUkhBTVBpakpKQWVkbUhS?=
 =?utf-8?B?SEpYbDZ3RXZaM2t0SE92ZXdYb0UrRG81TjEyZnVDYW1qOXBOMnpHSnRHTldn?=
 =?utf-8?B?QTBkOVI5WHJFaExrWXNicDB1cjF5N0liOFdnS0F6VXlhKzZBN1JldFNIR1dF?=
 =?utf-8?B?UTl1SlZRRHRqUE5PcTF5TmNnTjV2NnNsMG5BRmtSUnEvVzBUWFdzeFN2Y0ZB?=
 =?utf-8?Q?ZzNTpHFhFKEZ71FjJsY/g3Ifu3ImBKK0SFmdTFR4V8KMp?=
X-MS-Exchange-AntiSpam-MessageData-1: 7t2drBnVsrt3adLOzA588azePxxrOvpV5kU=
X-Exchange-RoutingPolicyChecked:
	eIYD8hE9zkfhVX2HgUqAKXPqpT4LTRGDjsY1RpW/JYYzzGWhBclisGPMsOtVCoI8VObozSSfNVA7kqXOtLLNQ5Z/ypTAMO6K89mKG+7L/rUr3bWSDBjCO2bGe6yFlsSSfO+drBm8BXhaetRmB1WipTPRAw++Vc+K8Zc9YnpKo4wQGDlHaO5xmF4+iUvmiY4yxoSqRGf4DSWnyDf2+puMLsC525pY4zVXdlb5Ot8AoJbANq1GFpL/rSkrfIktwMHXhXmkgqKwCdKDwJFAwypxHskernIZ4qYrYFxqn82e7oVFI+tLh/YpZwGtu9wOrSLITqgwHrbNvA6heCpwfAHhLg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	SXL3vA26MZ2ZHPurl3jhg9KgCtbLHdEb8WNpZA43dk38QmyQMwpj78MsWDkC1JldPbHcKRWNv8bOk1qzdFCNfwxInVf2wr70z13QL4gCGsFiwoNTNIgLS37+UuYa9teDdYYimbkdo7i19VmBq7elk655DXWsBT6QYkwEuye+lBGHx8oNfjo3CucOkFaIOpUxabOyOqAnfs/VeJsb9639XKdjWLy24lBbfeXNgYsYxke7MW51sa6HO0sqZvyu3ikRRA+AeZw6HYhu1RrFaIszgeIVZmkEovc3D8RK2l74dQV0oz84C7RkDQjagvRynjlmo3nQPnSUnMoPDTP6lSMTFLSd+GF2l6IQG2b226qMDNU9g4BqzCVCYtfWMyQh1r1VAd+gXYm8jxRM7jHlPRzr80QfSmLRK2/32nAnLL6SesQ+hzMDWMiMrPw1NLNuvp6DcOFMyEv0Z34VDUJis2by16vcnhTQziH4oTd/t7rTnnK0QbdFmuRv7WC6Hfu95GAHYY7BWzCYOlpKzaK9L8r8mfmJ+F5geSJ9NG2jXWHhYHGVTI44QfyFYIkgKNiPgxm+mE/1QMV+uWaar5Yt0c5X/FkYG46mJoO0N09RhvklQl1GHvS9RGxMqPU95DCwc2fH
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 90183505-2618-43f0-c23f-08df4ecc7d27
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:27:09.2383
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dQaL/7jA/S0JpNunLDMMB0+xNDIce68/HxQ5p39qEXnAn6innPR09oTeCUb8TpQxim4BFA1Ix0+kdxH+AF82RLq1e3+Gx6jP2TcmFi0phow=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR04MB7788

I think I once saw that bug as well but then couldn't reproduce anymore.

Anyways,
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
