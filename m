Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798054059;
	b=dHFqWSdhCm8lNTR1uIuPeR3P7MbO1REFwSt90tFSLhkXSVRpkpmP0SF48GEu+U+xPefw
	 kQkB1flyGsfgnE670zzV/39AALOh1laTrra3iwVGa5Eky0xmOeFabGwhPgU1EjLtv4Vb9
	 hb1O74k+KVGDkssMbL0wIeoB/TU5k1+EJK1QTbTXPRHE5JPyZQCsuKOuQpZkS+tK+aPAi
	 N2b0y+rgyhaGK26ep+3UL1gOFR2d4Oq+NkY35/hAMoA5baFpW6RHV+B2RpACX2N5BZsgK
	 o1B9QmIYXPahMNbuJWvXOMqyTtSAoUqUQoruENSqX2ZRTYYLstP/ERXQIgJMFxZCnlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054059;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=S6xDdPEGGKm6IB3G+TUgpZfRS22uVk+JM8E+i85xYVk=;
	b=hN1X0HT2er5CvzyXKz5GIB86yhnMj7vzA/39ovskMzoRo0mhTsu6W2Ig63dQXuSqI1CE
	 BiAm3F5Bk1U6VtTu1mj8UmISpKhV30SyZmK5QsAJLjWXK9UTaG8GPkMFnoF3ke1ISUdxW
	 X1dEa9ErKyLXqqQvViLHrSHGRvBS9jrSbOvcVF41byJ5klEnpeEV1L+LslQK8G6F/6jjN
	 gMOoWjMIkQuEDHsRHQV5MDR+9l7xEEgX7GoHZc0eCQOBrIRF7PQTrEPYFyiB51KIP5kpi
	 jdwXavoYlHa5Iocx9CK7D3b3ZQ3vgbwyEukctEX4Z/YJRGwT++gRlunny/7/K2c3otg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=studentva.wust.edu;
	spf=pass smtp.mailfrom=studentva.wust.edu;
	dkim=pass header.d=studentva.wust.edu header.i=@studentva.wust.edu header.a=rsa-sha256 header.s=selector1 header.b=HREXxqi4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.134
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11023134.outbound.protection.outlook.com [40.93.201.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD4A606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 19:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=studentva.wust.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=studentva.wust.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=studentva.wust.edu header.i=@studentva.wust.edu header.a=rsa-sha256 header.s=selector1 header.b=HREXxqi4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rre5WbRb11C9bJP6PSgqWmEAVH87ujmazVLmhYrDVJa9cQhJkayN3BOJ7/6/Ec7/WpFIDOLUrDjkKkGc2S4LqfM6g+g5Q0vqHpqkzyI0aiKG1wEkcVNkrBtXHHV5ikQvXT6X27RxZm+c7rwrXFqxcmm0T3psBkdQjyo7Xahapp3ZdBvPK1wJsaO6CphBvBO1mvhuLZtAwev0cLT4jz4yCdqozUlkOIlFTMfTUGrSnP97kKigogxP7ciLuELkc0qDat7QFEmREPDf/3bXEtRqAhL6U8PYJ7q1X8rnAh8OoBR58YFCmSyRag94EYWFC3IndzdNTeS9rPuOYISzg5p4lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S6xDdPEGGKm6IB3G+TUgpZfRS22uVk+JM8E+i85xYVk=;
 b=CluR60C1BMRB1HDBcNa3/8OO/dpdSF5f2qE+L21GY3zSOJ6K1ZX7EdCWDiHLwBLgcHBaPWk385ESk2eqvLQAPWnr/EcbS6JAlL+eqT1o+1Lq1XQ6ts560ELhLRpt5AkhDquuy9oESsxPD6rkvJ0evMBJUjOf+LSddzD4mCOTMiDeu16tgSDKg81sg7hepK3UOxgr9hhqF/ObVFqPzTZQjjKb9wQ2ZpK68NOxr2mFQwoGwXtAP0hJH63+2i2rdeQJM9ZKusqHNIbor5eDxSB6GcjrrleTfEDFVSNYAql7RSeZxKN3y8vt+OHoKAUTVS3Tg7jXnDfJj3SgYFA3ToWnBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=studentva.wust.edu; dmarc=pass action=none
 header.from=studentva.wust.edu; dkim=pass header.d=studentva.wust.edu;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=studentva.wust.edu;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S6xDdPEGGKm6IB3G+TUgpZfRS22uVk+JM8E+i85xYVk=;
 b=HREXxqi4rAeWY3tzsTHu9HDUG4n+Cb0CcEsbcLKmUSxrcC/AAj9q2+8Uc5X3jJVfkVu1g6ZW4iMbyp0kBXIw8HU0U+Pliav4kamssj5q3cjz/l3yT2W0Y/hpyrNn/Ol4y5NrfdmNPTc6xwqscc55ecNC6pZz68+HvXqfqfmin+D0EYIGupMWTTj/VO8kREuysWNC97qOAxk2nshMY8HkLJ5Sr87v+IbM+/zw/QDWNL19dDAwkhxt2tiE/rbOHeVsrJvT/QQD8sfy8SzBbd95g1iPiIEDMqENx1HyEYdPH3WyG8PPPEjZdys7kq5OtlV38+ncWwdON6Lvc5pe/qSRsA==
Received: from DM6PR17MB2602.namprd17.prod.outlook.com (2603:10b6:5:70::18) by
 MN7PR17MB006140.namprd17.prod.outlook.com (2603:10b6:208:5f5::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 19:27:35 +0000
Received: from DM6PR17MB2602.namprd17.prod.outlook.com
 ([fe80::dd91:ae10:88f1:5b18]) by DM6PR17MB2602.namprd17.prod.outlook.com
 ([fe80::dd91:ae10:88f1:5b18%4]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 19:27:35 +0000
From: Derek Lopes Oliveira <dloliveira@studentva.wust.edu>
To: "linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>
Subject: [BUG] Reproducible Btrfs delayed-ref EUCLEAN during orphan subvolume
 cleanup; offline integrity checks pass
Thread-Topic: [BUG] Reproducible Btrfs delayed-ref EUCLEAN during orphan
 subvolume cleanup; offline integrity checks pass
Thread-Index: AQHdkxM6eR85qx56IUStAMun1cgcyA==
Date: Wed, 23 Dec 2026 19:27:34 +0000
Message-ID:
 <DM6PR17MB26023E57C5429252C6D87A9CFE27A@DM6PR17MB2602.namprd17.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=studentva.wust.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR17MB2602:EE_|MN7PR17MB006140:EE_
x-ms-office365-filtering-correlation-id: b4937e6a-910a-450d-d547-08df612acc11
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|786006|41320700013|1800799024|366016|23010399003|6133799003|38070700021|18002099003|261021123027099003|10067099003|261021135927099003|3023799007|261021121427099003|261028144727099003|261026140227099003|261102123227099003|261022105027099003|261026121527099003|261022115727099003|56012099006|261022075727099003;
x-microsoft-antispam-message-info:
 R8IvxjPsZ4eMy0TM9wipV7/zSr1jNusUaK2/vqkvEp7cdQN2SdTh/kbBi8ryD04XY4wHo1BzmStNb9l859BM7ct3htmH1i+M/PdeewQAs4JAlZhJtAmgb+0kbOZMYfBd3BV7P7K0nSHf7rKr8RXjn2U6K+Fo/IL4eJ1NVMSYPAm7ZZ1Goy3oTjdsTs1sSZOaUwe6wE6iQxPYmBFOlLvpiFspMu1OQOy/YtLRPCtmDNBV5BWEj/Ao+94FYH07KOXUCgamHKc/pUnmIR8oAdMrdG7vUgirE3DRm3EmlVl8AhzmDGciBJGuGM/VIbmcGzlaeh8HfZTqdVz3FiMkzdZq/xoCf9wAIQMEFfG2DcTXUpf+hHo10OXmMVe9XupexZ6m3GbYS58+L4Bcoykh5fxlhrfAisE2pDHlYi0Icu03szY6+MJblscITlEURhNaZ4tz9aKTU5CmvGO9ymcUd7IEi/W+RtSBY9mSAridLDX48VF+aEnaVyiuxjXHDjWlCOWzMUnXpeJj5HPkEDFnn9qktnGRzqHPExKt41ejPPUmucKS7eNDi6NSn3AWwQVRos662e6qtB60R4xh48Mgtbv3VUDGYLWoec04YlKzeCzRP/9WBGUpU/3abFQRqudCs9GRYVkRHs05SlQL4CntJbH1lkl2oJ5P/8rygLL45oVrm7Tifx7d2WNb7OvWfSYOV+5kAFSHq0LqJYVSk7VOmaCwuPItB9CjQbuuOTE/wfAjvsQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR17MB2602.namprd17.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(786006)(41320700013)(1800799024)(366016)(23010399003)(6133799003)(38070700021)(18002099003)(261021123027099003)(10067099003)(261021135927099003)(3023799007)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(261022105027099003)(261026121527099003)(261022115727099003)(56012099006)(261022075727099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?j+V65NOuW+q5ha31SDIJDSPgibmkMn8+J2zIw0y0qnxJfizh43WOP9CBCr?=
 =?iso-8859-1?Q?k6ld2rw7AnSxsWMgKA25NnKapcweXkxbkSNOF3u9WRmDGl6eY3QNz8Rhc/?=
 =?iso-8859-1?Q?z/wvnBhQ+kHsZhUJ6BwucAg6aVGtoF27XF80BsW4ImyvExGRIAEjoOq5Jf?=
 =?iso-8859-1?Q?cMDaJrm6Vq7ZhxBpXBvlij9sH1g3JYcDDcqcH/v+VhFOhJI0QP50x+F8UL?=
 =?iso-8859-1?Q?YjvktgznmM+5OxoT679H/rVXy1F/rhs1q3p1SFXKkbB6vEazMU5fP7suOb?=
 =?iso-8859-1?Q?YSfwU7d7gF/QaMiUDMoQNwbs0zjZ8V/9mkdJ62YPrg1/5VUj2OmC5jybkc?=
 =?iso-8859-1?Q?jwMLDwqStb4LLMEeRDucjHE8IrFPN2JW6ZUlXzQ5duCA+RMpUAKtEv1/qC?=
 =?iso-8859-1?Q?8lXJWz76NNFF86tOj/yY+pF1KjPr4tK0wruyNuQnKpXGWF0XAp+Z9x5t2b?=
 =?iso-8859-1?Q?c0AA0aLGOZ2piLsB8OIE+26GYii//nzV9nSAzV/Lmv/pl6HVPPC1yc+pBx?=
 =?iso-8859-1?Q?fb20i/pNoTDmwyVp9cDAU6NTtoow/XHevBtNcwOqZNx793QLhcv/SX0WP2?=
 =?iso-8859-1?Q?6cEehkGW2RdLD4G3JQ0kAL0GDxOK0S1IhHS6SG2kfG7Jd3DNoGFNWZO5/c?=
 =?iso-8859-1?Q?S6igDWYBs5iEy4H+eF4qQ80apwC2j1J6hXt/dJje1XKRF1iN6l/PWArHOd?=
 =?iso-8859-1?Q?ptvLmZs8XE4wzzzBu6p3fIYFCME+19VCqgwTt4DpP7aK6HPn4d8h7BGcrT?=
 =?iso-8859-1?Q?PIRotv8moes6khM7LAakojVuUD8c41XykFwq+wICUmfAxYJj8hC8Z6ye1n?=
 =?iso-8859-1?Q?0XZMRHS35DpzUq3eWGf66/4wkK9R+G+Cr8y2cSJ6TwF0dZx2GD0xuXXLaW?=
 =?iso-8859-1?Q?m2tddyEmaElc8ZlfE2FG6x1kYJw39n2+wFnbfXMCDNftnqf0d2vks03Zue?=
 =?iso-8859-1?Q?S6W7ULcz5J+LyEjxy7naGqrUrivQ8IuMEP/cZjE+/h9PT1X1BrzNlxdow4?=
 =?iso-8859-1?Q?hXLkeiUu3nVd2JkA9Jqu0QMuwipB19C73Bf1KodD/P82Rod2PjGPZ2+a7D?=
 =?iso-8859-1?Q?5DEsQie9JovcNzUjgAwjETjj1nRbcGoy9Hd++PyMJ2sMRTQYzOcwHsgIGL?=
 =?iso-8859-1?Q?UnvNhnylDfymzUUn9a04N/z+uK0dbMA6n9YhN15J4RRk7ugbejzFE2ymEU?=
 =?iso-8859-1?Q?ta0DZPPCQprxoMwMKJS03gfT4Dmvn/IKu06LSue8BspzPXvT+wsCr79nwM?=
 =?iso-8859-1?Q?z1dGPdAvxeWbTtLGnQeKcKcy+jWnSzGAC2sK40+uX26GQKx+UELDY/7f/S?=
 =?iso-8859-1?Q?gurbw8fzvoySLba31fo/u2/kgrVfd8CRt20IutiK/wgnYm9fjSVWhPcbnm?=
 =?iso-8859-1?Q?Cd7b8IEIPFw6DBvl1LR8fdO3KpU+OcvQTfJGVmtHm3YEOwUeEPPn3ig+3H?=
 =?iso-8859-1?Q?ORD5BTNdgihf4dxJOTHr/V4S4Wdo9Wz2x8nx2depDxpaqXQ+nSdo5bjNX1?=
 =?iso-8859-1?Q?kHKIqpnJfHqlVoqGKMB8S8M747RMV2qZ2BOBh129HGuZ40MtqmE2CdyW/I?=
 =?iso-8859-1?Q?u/YdJGsXTW82FgWpF0YoYK274bvfIOVLkJJahOCmJNpga8FZ0utSe6RTey?=
 =?iso-8859-1?Q?zzD/v/YSaj97g6bSlM4ixd3S7FrixAqDoQWry+VD79NzIMiGXCsyrwW2rw?=
 =?iso-8859-1?Q?306Xaf57r2wcWq9jW3L98xOO2ufc72GgJHvTQyVTrufF7qMizgepmenLWW?=
 =?iso-8859-1?Q?nSz5Gq5IqZ9bKrZDOQuEQoTfbEg3tJgrnZLXoRCUKykFxmNuii//0DP079?=
 =?iso-8859-1?Q?NscTcyw+eg=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: studentva.wust.edu
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR17MB2602.namprd17.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b4937e6a-910a-450d-d547-08df612acc11
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 19:27:34.9716
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2960269-79d1-42b8-ba8e-0e95d0e6cff4
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uC+52k4ZNSSJD5ly7DBpwQ2zr3VfuxzYPE8Di5oxJmBrSdvH16wf2nx5AZxGppRiiiM4oTqVkAbkv8wxW5j3TUM5oMM47kW/52hVX8Z2zRg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN7PR17MB006140

Hello Btrfs developers,=0A=
=0A=
I am requesting assistance with a reproducible Btrfs filesystem metadata tr=
ansaction failure that prevents my filesystem from remaining mounted read-w=
rite.=0A=
=0A=
The issue appeared following a failed Nobara Linux 44 system update and its=
 automatic Btrfs rollback procedure. The filesystem remains accessible when=
 mounted read-only, but attempts to mount it read-write consistently result=
 in a transaction abort associated with a partially deleted subvolume.=0A=
=0A=
HARDWARE AND ENVIRONMENT=0A=
- CPU: AMD Ryzen 7 5800X3D=0A=
- RAM: 32 GB DDR4=0A=
- GPU: NVIDIA GeForce RTX 2080 Super=0A=
- SSD: Samsung SSD 980 1TB NVMe=0A=
- Filesystem: Single-device Btrfs, approximately 900 GiB=0A=
- Root subvolume: @=0A=
- Home subvolume: @home=0A=
- Data profile: SINGLE=0A=
- Metadata profile: DUP=0A=
- Nodesize: 16384=0A=
- Sectorsize: 4096=0A=
- Checksum algorithm: CRC32C=0A=
KERNELS TESTED=0A=
=0A=
The same failure has been reproduced under:=0A=
- 7.3.8-201.eac.nobara.fc44.x86_64=0A=
- 7.3.0-203.nobara.fc44.x86_64=0A=
- 6.12.117+deb13-amd64=0A=
The third test was performed using an independent Debian 13 live environmen=
t.=0A=
=0A=
The Nobara 7.3.0 recovery test was performed using a custom Dracut initramf=
s, before mounting the installed operating system or starting its services.=
=0A=
=0A=
Btrfs-progs versions tested include 7.1 and 6.14.=0A=
=0A=
REPRODUCTION=0A=
=0A=
The filesystem mounts successfully using:=0A=
mount -t btrfs -o ro,rescue=3Dnologreplay,subvolid=3D5 \=0A=
 =A0 =A0/dev/nvme0n1p3 /mnt/nobara=0A=
After unmounting, attempting a writable mount using:=0A=
mount -t btrfs -o rw,subvolid=3D5,skip_balance,nodiscard \=0A=
 =A0 =A0/dev/nvme0n1p3 /mnt/nobara=0A=
consistently triggers the following failure:=0A=
BTRFS error (device nvme0n1p3):=0A=
extent item not found for insert,=0A=
bytenr 1772728029184 num_bytes 4096=0A=
parent 1168311713792 root_objectid 260=0A=
owner 79654160 offset 131072=0A=
=0A=
BTRFS error (device nvme0n1p3):=0A=
failed to run delayed ref for logical 1772728029184=0A=
num_bytes 4096 type 184 action 1 ref_mod 1: -117=0A=
=0A=
Transaction 291851 aborted (-EUCLEAN)=0A=
=0A=
BTRFS: error in btrfs_run_delayed_refs:=0A=
errno=3D-117 Filesystem corrupted=0A=
The filesystem subsequently becomes read-only.=0A=
An earlier kernel trace also reported a tree first-key mismatch associated =
with this logical extent. The expected key included a length of 4100 bytes,=
 whereas the observed extent item had a length of 4096 bytes.=0A=
Pending subvolume deletions=0A=
Running:=0A=
btrfs subvolume list -d /mnt/nobara=0A=
shows:=0A=
ID 260 gen 291810 top level 0 path DELETED=0A=
ID 261 gen 291803 top level 0 path DELETED=0A=
Root-tree inspection confirms that both subvolumes have orphan items.=0A=
Subvolume 260 has refs=3D0 and the following deletion progress:=0A=
drop_progress key (78976832 EXTENT_DATA 262144)=0A=
drop_level 1=0A=
Inspection of extent-tree metadata also shows an existing extent data back-=
reference for root 260, owner 79654160, offset 131072, at logical address 1=
772728029184 and length 4096.=0A=
The oldest retained superblock backup tree, generation 291848, also contain=
s both orphan items.=0A=
Integrity and hardware diagnostics=0A=
The following completed without reporting filesystem errors:=0A=
btrfs check --readonly --progress /dev/nvme0n1p3=0A=
=0A=
btrfs check --readonly --check-data-csum --progress /dev/nvme0n1p3=0A=
=0A=
btrfs check --readonly --mode=3Dlowmem --progress /dev/nvme0n1p3=0A=
Btrfs device statistics show all five error counters at zero during the cur=
rent recovery attempts. However, corruption errors were recorded and reset =
previously.=0A=
The Samsung NVMe SMART health assessment passed, with no reported media/dat=
a integrity errors. Memtest86+ also completed without errors.=0A=
An attempted read-only scrub aborted without scanning the filesystem, so I =
am not treating that as a successful integrity test.=0A=
The filesystem's ordinary files, root subvolume and home subvolume remain r=
eadable.=0A=
Additional context=0A=
Nobara's updater reported a successful rollback and restored the root subvo=
lume, ID 262, to /@. However, the orphaned subvolume deletions remained pen=
ding.=0A=
There had also been previous system instability following a manually modifi=
ed NVIDIA driver installation. I cannot establish whether that is related t=
o the original filesystem inconsistency. The current failure reproduces ind=
ependently in a Debian live environment.=0A=
No destructive Btrfs repair commands have been executed. Important personal=
 files are backed up, but I do not currently have sufficient additional loc=
al storage to make a complete block-level clone.=0A=
Request for assistance=0A=
Could you please advise:=0A=
=0A=
Whether this is a known delayed-reference or partially deleted subvolume cl=
eanup bug.=0A=
=0A=
Why the offline Btrfs integrity checks report no errors while the kernel co=
nsistently aborts the writable transaction.=0A=
=0A=
Whether there is an appropriate targeted recovery procedure for this specif=
ic extent-reference inconsistency.=0A=
=0A=
Whether the interrupted deletion can be safely completed without rebuilding=
 the entire filesystem.=0A=
=0A=
What additional diagnostic information would be most useful.=0A=
=0A=
I can provide full kernel logs, root-tree and extent-tree dumps, superblock=
 information, and a Btrfs metadata image if requested.=0A=
=0A=
My objective is to recover the existing installation without risking furthe=
r damage to the filesystem.=0A=
=0A=
Thank you for your time and expertise.=0A=
=0A=
sincerely,=0A=
=0A=
Derek Oliveira=0A=
