Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796478546;
	b=beh1fJowiYfNxgE3ccVxAFkVBYQEiENfijGkam8cr4V4nm5cnyRo/JFZmJANVbFlvuwt
	 3N56cljPuFR+8F8O6RtZNioszBq9id84R9IhWRd+sZxHLTm5WzVy5+KiZnn1MyWl73kKB
	 KhGFKB9OWFhe8PvByhiPwSDS77IT7XxGNPxUW3Ya0hocExCtEmEN2kwvwD0HOYDKZtHus
	 OYoTPUzQJp5nxwC5hbYNXdAM4Mdg5HMGN1gqx0BQQoXorqW/nDOwna2hjhySBYM7nNU6D
	 OlyJPMQisnEU8sn4p+IY+oXyHtssmQ9npTYlysKTpZbMz4DNLvt0vnm+CKV2XbtZLug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796478546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Fwt68Fyn9zIGgHZ2Ksd4VKdKhvXQk+SqpZtVljtjJ7o=;
	b=ynUXlMWdUwegjQeoyWddqceERzW2oiNBjKrHmmgJ6N220zEnWhuFtEikNC/SVorUFWR7
	 0yYHyrAOBeSTwLP6g5d9iy1aPnemAPncl1uyVW6ttIe7+H8o9JfnKJAmCbjDa3/SxlzYN
	 XSEY9kmyG58WABHmO85z4NUI0MVjIqAI7sjiceRmTlx8RpzyebEKvoZgPVJGACUYi/OaJ
	 ZtRjZSg4GI/EkEsY2MuMhM6urVIzJpnLek657oTfmD3ORzaIraZFi8ZztAry3u29clkdb
	 EAkxmvkbp3F6u6jTD8XHScR3vcGwuc6UZ0mN8IWAt2XD+5nLrlJI7dfpIjOYHEXqO/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6M7AJgY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7C44A606A330;
	Sat,  5 Dec 2026 13:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6M7AJgY
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A256D1F00A10;
	Sat,  5 Dec 2026 13:49:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796478546;
	bh=Fwt68Fyn9zIGgHZ2Ksd4VKdKhvXQk+SqpZtVljtjJ7o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n6M7AJgY7s5CBDRJUxbUuX/8MeK48LdZBruqqwfNn9bAycG7fKatWThLxt872IDjO
	 GiY2ntownyxUPde3UlQdxGhmKBEI2+pCPILslrJ43bNxUx0PlnoVAARRFPkamtBdE2
	 RJ/BeTBkeUGcNwlasegfEVrttI21wwo+0/soNar6k8KECY8zhCQXFz3HRkNAVOCBKD
	 d61erKbvaqBLid7KLiLEo2ZlPPUMeXQ/BIuKsZO4rBt88YfDjy14oKhYMUHMRQfRIp
	 vRt5ZtwNqKlVOQcp2JOJ0j/Ltp1qfN3hJ/NZlizulDapNeALrJ2p0Ovf6q4kI/tfSe
	 FDGnnlQal7QaQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	aleksa@amutable.com,
	alex@amutable.com,
	viro@zeniv.linux.org.uk,
	ast@kernel.org,
	akpm@linux-foundation.org,
	andrii@kernel.org,
	luto@amacapital.net,
	arnd@arndb.de,
	baolin.wang@linux.alibaba.com,
	bsegall@google.com,
	brauner@kernel.org,
	daniel@iogearbox.net,
	david@kernel.org,
	dhowells@redhat.com,
	dwmw2@infradead.org,
	dave@stgolabs.net,
	dietmar.eggemann@arm.com,
	eddyz87@gmail.com,
	emil@etsalapatis.com,
	ebiggers@kernel.org,
	georgia.garcia@canonical.com,
	giuseppe@scrivano.org,
	gnoack@google.com,
	hughd@google.com,
	ihor.solodrai@linux.dev,
	mingo@redhat.com,
	jmorris@namei.org,
	jack@suse.cz,
	jgg@nvidia.com,
	jlayton@kernel.org,
	jolsa@kernel.org,
	john.johansen@canonical.com,
	corbet@lwn.net,
	josef@toxicpanda.com,
	juri.lelli@redhat.com,
	kees@kernel.org,
	kprateek.nayak@amd.com,
	kpsingh@kernel.org,
	memxor@gmail.com,
	lennart@poettering.net,
	liam@infradead.org,
	manfred@colorfullife.com,
	martin.lau@linux.dev,
	matt@bobrowski.net,
	mgorman@suse.de,
	mhocko@suse.com,
	mic@digikod.net,
	rppt@kernel.org,
	neal@gompa.dev,
	oleg@redhat.com,
	paul@paul-moore.com,
	ptikhomirov@virtuozzo.com,
	peterz@infradead.org,
	rdunlap@infradead.org,
	serge@hallyn.com,
	sergeh@kernel.org,
	skhan@linuxfoundation.org,
	song@kernel.org,
	stephen.smalley.work@gmail.com,
	rostedt@goodmis.org,
	vschneid@redhat.com,
	vincent.guittot@linaro.org,
	yonghong.song@linux.dev,
	zygmunt.krynicki@canonical.com
Subject: Re: [RFC PATCH v10 26/28] ioctl: Register the runfd ioctl range
Date: Sat,  5 Dec 2026 15:49:02 +0200
Message-ID: <20261205134902.1870224-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-27-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org> <20261205032633.1702772-27-jarkko@kernel.org>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documenta=
tion/userspace-api/ioctl/ioctl-number.rst
index ee1f8cd048c2..c82674453d79 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -385,7 +385,7 @@ Code  Seq#    Include File                             =
                Comments
 0xB8  01-02  uapi/misc/mrvl_cn10k_dpi.h                                Mar=
vell CN10K DPI driver
 0xB8  all    uapi/linux/mshv.h                                         Mic=
rosoft Hyper-V /dev/mshv driver
                                                                        <ma=
ilto:linux-hyperv@vger.kernel.org>
-0xB9  00-0F  uapi/linux/runfd.h                                       runf=
d uAPI
+0xB9  00-0F  uapi/linux/runfd.h                                        run=
fd uAPI
 0xBA  00-0F  uapi/linux/liveupdate.h                                   Pas=
ha Tatashin
                                                                        <ma=
ilto:pasha.tatashin@soleen.com>
 0xC0  00-0F  linux/usb/iowarrior.h
