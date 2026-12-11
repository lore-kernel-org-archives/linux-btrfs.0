Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796976783;
	b=Q0DqC59drSlUfQhxLdzqD45VTOrFE9BdYF4tAOgyrmOHABgKa9ByhRqPZqKLNCN1sKGe
	 fj9cZZ6l6fZ5Yh7vI6EufUpNGH3XOCOaHOs9/KjC4Mel9be8hSNkNCwNX/FGG9n+aPs7Q
	 npu0pf4QrdoV/rpAK9fzzXi06Muo10hDZvrXgGSxHJuH8uLk2jd4m45+aGFUCrrlQ/C6U
	 7223GfoeG5V/bSAMEKCv7zQnj5xKRRRhnoH5x5/VIbIOISW5lLKtfVrcG6XD+/dNKd8kJ
	 U9ZEzgeUSKDJUNxT/M4wEI+zY6cZ1y71nFftyBY3SNmI206LfJnk+WQGe6BG0sS/vcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976783;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 WDCIPOUTBOUND:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=E6SyQMX4p7wkXq++2DfPrjJ30wksTvvtw+OltTYAx/A=;
	b=sLlI0mvSiaQtVZnlJOaUqUSB9AqteFt3ImiSJq8B2HTgCyq8WD8MC45ArHEqEzlBB9D4
	 BVE45OgggfKYfpygwCgLof4Oc/c1IjL7y6N0RDxcdCix2GoapDBH7K24XQyPhy/xbSFaA
	 vjD3UiVSj3qTujDCekyODhaQfjwwyH9zRP9tYJ0Qw8G9lOrIZ466JCMQGh/q6C8ncG16Y
	 zxTGISxqr+wbW8oVTwIsL5feT1vEQ5+roQv61+vH8wqityXyrT2YszT2EntI2+s8xFRid
	 pf1ES2nwvrauIlMJz2VAUGcSohlrg2ea+KSuPey3nNhYZP/HGvQkF/oRgTyxBBWy/dQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=dtyQcKej;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=Qjlbv+xC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C0D606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 08:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C0D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=dtyQcKej;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=Qjlbv+xC
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796976782; x=1828512782;
  h=content-transfer-encoding:subject:from:to:cc:in-reply-to:
   references:date:message-id:mime-version;
  bh=B6iDa5L2Y2LRGiQzm2MRp9JEg9YdJvKtsvCfbDopXIQ=;
  b=dtyQcKejoWceacOXR9OMN3l2gOe5aTqEcuWCs+f5X1Z45fV+i8Kha9Ev
   kGevghzVRV5rO4qbPObu8kKmb+PvaJXalkhbs1jhXdlxmAdVA2/Lp7W2g
   z777qbjYnuZeKIhSnk+TuOsoqLXdN6Gw6PtEkLLaBBeBsPrnBD6Kuv2yL
   cZ9GOLyoN4AOCdhLieMYY3rX2I+5IIeLW2MLWEy5gG4F4EuPfw6Tv50yz
   /8m3pLNxQwBE1saGvuehy+vqcesR6i3JSkYaoFQopQ7LOaAxiUSEbkLEi
   +OM4exwga+WA60I939kD+NqvpSa9wE+3SJ6ZFmtAvLDxhOfzKncAO6g4t
   w==;
X-CSE-ConnectionGUID: P68Jdn08Rvun8o7YhySglg==
X-CSE-MsgGUID: agB22FpmTOeNYt3cDPhzGg==
X-IronPort-AV: E=Sophos;i="6.29,91,1794844800"; 
   d="scan'208";a="158814856"
Received: from mail-westus3azon11010061.outbound.protection.outlook.com (HELO PH7PR06CU001.outbound.protection.outlook.com) ([52.101.201.61])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 11 Dec 2026 16:13:01 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wTZcKXT1T6b32TBlCattkEmz/4n0x/1DqhqQ3DtYI1VfEtLlnMKW2A9uXAGaPSe+SAOGTS/lvzdl6+YDwpmPvGzxKRiwajiqU6hwM84CKkhgU+5oEd5zPqUhiIbQYp+y4B9AtM/A/X48EjMza4EgoXzN7tS08EDLL3D9xCIIOzkUFzkct9n+giaNO34B0AU/+Q3B1Ed3IVfLtEp7/rLlRJtg1hg1GC/rpbWmcCsHKKYSXcDwdxJjDp2/XiaiSsb0J/LoxcL0dIx6Sxn8FuT6RP7NNDou3lT/1uZbV8C6Y4Ej16sSJs5Ax9s0JZATeDvod1NX7u3/7cgAu2kWzk8DFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E6SyQMX4p7wkXq++2DfPrjJ30wksTvvtw+OltTYAx/A=;
 b=lv0tYHGgQvOE8VEguKZmXw0NO/njDEgGa6NiPaw7nN2BwxLe1Ofvndm9BDmQGJSeLsLCCMZXbQ47fxxVHLpdBMSjX20eT3ULm6T5RaTp3o7Ov3cfWn9DvthwX9cnWzDjcuuQY+UJdHdhRP5OvjJWn3H4T/NfXBSx6piQLJ68hsEGYlz8l1eaSMY7dxj4Ui4jzDLX717dDz9sBF64ob6bdCZaVUc8PoSxW+pVSNhWUSxZ+CWyNhw2dLN3Z/k/2x6BqahSDG190O2uLjKwxtCalGplE4T3oasctfK4+ayjdcND02MGReCdPDivFXII8Ux5gtzVt32NCijlx180Pomy5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E6SyQMX4p7wkXq++2DfPrjJ30wksTvvtw+OltTYAx/A=;
 b=Qjlbv+xCICpnct0dWsKxlNk3LQ3jEDphkgYgCLBppKOUSIC/64T40mTh4fEiBMkiPlxzgT4NP2XApi/N2akHRUxctbjjw1Nqjay85Pw/q4n5ONKX8sY6TTtmRcfNwO2ZQKQcn2FJlbel/LRNKpeNUWEhREZ+nR5aWoPji1QFjZY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by DM6PR04MB6394.namprd04.prod.outlook.com (2603:10b6:5:1f0::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 08:12:59 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 08:12:59 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] btrfs: do iput on failure to allocate path in
 btrfs_remove_free_space_inode()
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: fdmanana@kernel.org
Cc: linux-btrfs@vger.kernel.org
In-Reply-To: <393b60286b2e28782ba1d779bad4837e8cf92196.1796837518.git.fdmanana@suse.com>
References: <a69431a99231428d6a4e167e797351139abcf82a.1796836422.git.fdmanana@suse.com>
 <393b60286b2e28782ba1d779bad4837e8cf92196.1796837518.git.fdmanana@suse.com>
Date: Fri, 11 Dec 2026 09:12:50 +0100
Message-Id: <179697677042.266219.15737405084908969224.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=630;
 i=johannes.thumshirn@wdc.com; h=from:subject:message-id;
 bh=B6iDa5L2Y2LRGiQzm2MRp9JEg9YdJvKtsvCfbDopXIQ=;
 b=owGbwMvMwCV2ad4npfVdsu8YT6slMWRLb+hqX/v2xJGy4l9f2Oe9cBLf3av/n1+pvnaDr9eVC
 bfOSAV0d5SyMIhxMciKKbIcD7XdL2F6hH3KoddmMHNYmUCGMHBxCsBEylwZ/oqc3rSJ38S/+yvv
 1DOnV11m5TvillUsdGrrTaFyz8MtvEaMDGcWHcgrWfTzKYPQ5CQLu9Dwx8FSKcmNgZ0TGJfwzT8
 1kRcA
X-Developer-Key: i=johannes.thumshirn@wdc.com; a=openpgp;
 fpr=EC389CABC2C4F25D8600D0D00393969D2D760850
X-ClientProxiedBy: FR2P281CA0153.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:98::20) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|DM6PR04MB6394:EE_
X-MS-Office365-Filtering-Correlation-Id: 85eba0b0-5906-48e1-f7fb-08df575e91a3
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|10070799003|23010399003|366016|19092799006|10067099003|22082099003|18002099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261026121527099003|261009223027099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	RERI2mmRkZHx+VFNvtQVvFehOitXXxICbiKIBHU/5KdTwC3MaBc43Z+o9YO67azVmQXiTFllTJP0ei8nLm04G7lSDwwKheUca9WQzlKuQhXwqxLiBNsmiNjvaX4epjJLHXfDaYBrLVig8fL5o7soZrYR0jD77YOpIvjC/1uijS/sZAj3AW1HWFs8ZVv4S4sA6xWlh8/Gtm3FXE2qPYTHUa8wq3Hw87Bb2S7GiXuPAQOfLnzcIYDLxcId0l0stTcPTUiJ3KxgQD0l9cJyt8XzK+2Na3ay7xr8qboEHEmwH99eZ1X22kesViP6jAMJV1ZSL3pyIghOZneyaR1r5tYGXVzEQdGSh5niDR/zXH6hZqnjsKnBVtyRkoV4Kgr71U58U1YSoNrwmOhmEB2kHCMDE7jSxGm93OW31OBqb9PD8vF4YheIejFs9XFG67eozsw93oc9z8n2JPyFDyfzrJafEGh0WmwnuIRtjg7+zHSVAcOamPBkc4RmY2SYKzxq0I9Mbnvknip9ZXZTOR9ycxWGn0bjq+VHksrPkBA8Vayut8RVvbScx0D02LiF0Ib00u9cBARLlRiXsv8tP/nLEuqYcnB/O8PrMymu6wMRWmbwBMmmJRwa2BAc6LV5LgmgFtliiy7Td97XZaoSAcWNq/CK2GuhBz3UKVY6017cw8usyjM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(10070799003)(23010399003)(366016)(19092799006)(10067099003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261026121527099003)(261009223027099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OVV0OWtjN0N6NTVRVXpvUllvS0xVNVhkd3h2VHR0SXdiU1F4WFdWLzNCNFhM?=
 =?utf-8?B?QWdhY1hBbHVuY3lyOUx0YzdDalZ0ellFdU13MFMxWDJJcmZZaGJXdTN1WjhG?=
 =?utf-8?B?NG9lYVRzR2YrSlcyaFYvbkt0SEdXMkdyR2dBeUoyaE9nVC9GWm5wYWV1eDF0?=
 =?utf-8?B?bDVvTHRublZsUlVrVXFLNkNZVU5xZDJmcG5vWEJrT3ZFcC8zVDlrVEJ3cUpi?=
 =?utf-8?B?NDVWYnVXenhMeXg0MmFoQ2lWTnd2cUcrYUdBeHNNS0FZbWl2S0ZvdHZrZHl4?=
 =?utf-8?B?MUZMclVBdUFjNUY1K0w5YlgxbVoycmh0NzJHcGNva29saHF1dCt4RmJZMDQ5?=
 =?utf-8?B?NGYzaStFNDQwK2IxbFJTNmxJeGtXRmEyMzBBbTZOczZqVzgxTXBDRWtsallT?=
 =?utf-8?B?b21iajlEbUFDWVdqMEFkZFkyemN3VWRDUG9aTXEyN3dlZ1hWRTVVOHpJc245?=
 =?utf-8?B?VDNVbW5na2xnbncrZG5zeVo5TnJUTkNOdXJBL3ZRaVZqclB3L2p2dHp4QitV?=
 =?utf-8?B?TEcvajNLMU5QdzJEUWdERnlVbTBRR2toRlE0MWxjNGt2YUhUU1JIUHZKNTRH?=
 =?utf-8?B?Vk9NRWhKbFhwNXJRMWRBVjlRbnpXOHNrclJnNHdFNForQWh3TVNoR2t1V0pB?=
 =?utf-8?B?dXBOclo5N0JRZE56U0RJNW0veWlzOFBVbUliVXdQdVJneWgzZk5iVUVQanZl?=
 =?utf-8?B?K2J0QkxLMlo2MStDMG9kb2MxK2JkOW8xQmpYdk1ucHhySjRLa1Zma3RidExq?=
 =?utf-8?B?WHpCRStoNFhxcktoLzgzWlVVMkxtV0o3Yy9zdndoa2QzWFQ1ZmwyaC8wdzZN?=
 =?utf-8?B?NlBodndSQmFRVW12SlZ4N21rbDZoaHVsREIxc3U2Qmx1cFBOM2lzbjUwekw1?=
 =?utf-8?B?M3BRZlBTZmlaYmErZzgzMlhZcDJmWFcyOFN0Y3dCZXhMQ2VlV2FESVlFajF4?=
 =?utf-8?B?azRhcUd4WVF3ZWtSRzVUQUNpL3U4cnByQWNPOWJ0dkI1aU96WWpmWGx0ZXhr?=
 =?utf-8?B?Y0xRY3VLU2V5MHdSY2hpZFFwek9RaUo5MlJKK3ZiMTJiVzEzUzVMckRLM3BC?=
 =?utf-8?B?SGJIQ0lROFpiSkFTQXBKTXc4SWxFZVlKT0loclZTMU9XcitWN2h0Y0RCNm9O?=
 =?utf-8?B?OG5uY1FXcmIzMWNXS1puY25vdi82ckZ0V2FlakN4bmVVbWcxZ3B2ek9EL3VF?=
 =?utf-8?B?TDlmQnNCR3A1akV5c01IMXZqSkc5ZDJNVk14d3hMMmxGZ1lxakwzL3BKNjFM?=
 =?utf-8?B?Z2hpTy81cUxoWHZaNklTN3JsMFh1ZzhkZ2hZbjQ0S0dmc1M0T3pBVUY2UEd2?=
 =?utf-8?B?cWc5c3RCeENwMW45cFI5NVRnSE4xQktFdGE0dnVib3BnNHdJdndoTlR5Slpm?=
 =?utf-8?B?RS9XUEREdUJTYXo2SGhBTFgvakZSTUh5MFRNcUluL0xTVmV6N2thbWNhakRn?=
 =?utf-8?B?VDVZSGtkMTZGNDNKaUk3WkJCTjJ5WkdhWjNkQjlLc3MxMzlUMnJvMmVtelJh?=
 =?utf-8?B?Z0hCRUZzWXZIWnB1WWltOUZBRXJVRVdxb0hxZ0lBbEZmYis3dmVrVW93S05P?=
 =?utf-8?B?anM5STVidGRCY3BmZGh6VFJUN29ZNkNwZG5NVTJNN0NpYTFoRHlGUEhRVDM1?=
 =?utf-8?B?VTNFdEVWcW1ZZ0FSYU9uOVc3c1JVc3FmT2JUMlZiWHZ5YzdDcnhtTTgzTW5B?=
 =?utf-8?B?RW9SZi9VWjlUQlFTRkxFejBVUkNESUlTSkdmNnNqZFcyekRXUWF4R2N3Ym5X?=
 =?utf-8?B?a205LzJKTm1rWTBvb2JQYmJ2WmhSdzlYdjQ4QVBJc2JYTEQ0SDJ2T0xod3pC?=
 =?utf-8?B?RG9BK2FQVC9tOUNPWjJ4UGU2RFE5SlNZdGxaUFI4R1BQVWRjdU5HbjFFUU1I?=
 =?utf-8?B?dFhmRFphbXNhNGc2eXo2YStidWVWTkJPTndtTGNxbXlxNURJeG5mZUFoUnEw?=
 =?utf-8?B?b09XcVlJa0pBeFJPK1FVNVpaZGJkay9ELzc3WnUxN0FWODBLN0hLYmxXSXZL?=
 =?utf-8?B?dzdna2VjVFBXNWl4cURVd0xxcFZ0Y05qN0xJc2JCWXRwVnRBVjlQc3FscmJI?=
 =?utf-8?B?d28zakRMSHFwams0Y1BGYytIczg3L0M0WE14Z2d2T2k5TmU0VGtWeGkyaERT?=
 =?utf-8?B?MVRMajRkQnN6UkRFbW14bHJZWmpCWEt5UThGcWMxRXprYmFiQVFrY3NFU0Zw?=
 =?utf-8?B?dHhWVm5PQmlPeWpzbytTVDhLM1NaTS93anBnZXhpUTRWamJlWDBnZjVlODVx?=
 =?utf-8?B?QjlOcUNoUHJzOVdyZkZLR01JSzJDR2ZBTXBBRzR2ekErRXVqOUdDWUhndVUx?=
 =?utf-8?B?aWRjejRzTE50MnBtNVZmRTJ1ZHloeGZXUUFDc05UekZHQUZleHR4WTVBR2kx?=
 =?utf-8?Q?HqfJVkcLqVfFhy30e7M/5Od5L6kzVKoYMMbuPSxdEYa4H?=
X-MS-Exchange-AntiSpam-MessageData-1: Qgbr4pryo+1x09cWBIJRALXuhJ5wCtZ6O/c=
X-Exchange-RoutingPolicyChecked:
	moexLWhuZwj8KWamMqho5RlDv99m7Pk+3+zmBX5+9jzeqfwlEh6FfuwYw2ejmhSCupFBpfrl903v1VEaHVc+CZdW0ejDNC0LAHj0GiOW0IrXFGRDsWmdaf1T1GIrD+u4q+q4Us15+HM3YvMvwvGHE2f1DomYvrc0yG6K2fZNFApqUllCOhl+EGdzJycSeeFLq5f9gL0W/ddUHO+2pZwsKrqo1MdqAzFcVQqp5enaSqbxCB0l0jo2Vz1PTzIAsI5KUtqhYHBdGbXIneYUl0ZiEaKubg/2iFh/n/P4WGEor25PsL94rXHS91JCNN2USSSjTAUzQOltyqF2QKRBekvGvQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	wKKRJtFY6zyBIisWrmyd8m6EeDQFEWMqVuLcLc0WyY2I84Vono5Wdz786nNb+rulR4wNT/XVmh/Xh71bfEYFGE3ljvIPSgn6qg9CPkt2Et3+tj41LDANA5bfNObZySpnDQvZ+zJVOAEz1BvThamQh0B1ye7sc1lmGX26WVTe8MKr6/wrW/bgaYmkCrA5cjdM1jSOe8jo1ucmUcC6SLnigE/jk1PjlKcYf3TCMvo59ifdZ76HaJw0hrW7u6Gn1pdUiEQsbrT/dBqcvWB1t4lpWwxFJJPBgcjJkslON7UCbRX6Gy0Gbu7YaCEUM3KJW5n3obhw9O7Yfi0YPeqDmyie4+0bI74d4RIYRNWKxpq5RT+s0UU/SiLKT3+h2Nau2grUgEAaDyxfB/w3Gj8M17xDQEl5L7Da68wWXAqpRPTa4UOHhAIxsSJRODwAgXcJu/wlxsjBG5xoVmlRK0WrgD7GzqOv90WUKMeDrfKvmjvY/Fj62pswifcACrRjjaIKNXJyoJqDuVtRXvuwCKytPxzFYLWJc2T+emfsJM8u9AfNUAUcrwEEuhymxgV96DvL8f0CrvgNgSkQX1KRNG1Jr+GnCQ1rT7w15kI0upBsa6ZKWT17PiSLA4fhQF29k+aEQUIG
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 85eba0b0-5906-48e1-f7fb-08df575e91a3
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:12:59.2717
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J0pW/GrzYRIQy97Ba/GavWslW3oJor3etEimEZbbL5rFSnCMKF886Hrbdnc+PniltmndtSHfSXoiJSeEoIT8QFFTo5xVADnY+KbJBnCIebQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR04MB6394

On Wed, 09 Dec 2026 17:33:32 +0000, fdmanana@kernel.org <fdmanana@kernel.org> wrote:
> Callers that pass an inode (only btrfs_remove_block_group() at the moment)
> expect btrfs_remove_free_space_inode() to do the delayed iput of the inode
> regardless of success or any error. So add the missing delayed iput in
> case we fail to allocate a path.
> 
> Note: the inode pointer passed by btrfs_remove_block_group() can be an
>       ERR_PTR() (odd interfacing, but that's what we have atm).
> 
> [...]

Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

-- 
Johannes Thumshirn <johannes.thumshirn@wdc.com>
