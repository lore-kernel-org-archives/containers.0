Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796478541;
	b=INbbU0L5lus0woXLApWQ34f5+Mh7dJ0Ox7A2C/T/k229qI3ThnWfxw0EKGZ2xI3oJl4m
	 nR3TH8tOgAYKKY2JCEetWs8itqcbFcb9e6IndNYyxCXpMUeHVMQz27ChcNiHeQvZgSnFV
	 hg5DwVrEbRyM1Z1ZDpNQVQMu3n3WapOXHoH5Ar8YmxuyUEyrZLYE9mAf7WgZTvDzXNwRA
	 8z/58WmFJDjn0S2K+fDnC8BPUXIXzdgZrQVbz3ZyRLh4WF4C2rLeNf/S6kBCtIH6fhAl+
	 JSnoRRxCpWw9jn8XLQOu4d0sTnYT6sC2V+eL//o33scUA5vZxe7dfR+KIz9lvakIXPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796478541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EGWmLTmKWThv+jVpRNCD3OhHjfPMKknafP4+N8zI6Nk=;
	b=bKJM+7IwnV53vY4OvPp9RsGMvaXKUslBAjgeE9qnRSf9pprqRyngn9JjAGPf6Llp+eSS
	 q9xOPtFsGNSGZ+Q/TgWHL1v1v5tPha5i/OPLhI5Bwn1Io/ZX8HBhI+QxBYgPFf09Ciaq3
	 nF/LgxE1SjOPl+ZvbuDLnMiy+mUFtq+VuzXMiFzOyS95vuGLRR/0Pvrkm0kvJ9/Rv9vgC
	 BhLRra+yAWOZ9z6c+JEpru8uKJasd+edcZQrcdvUevKAPU1thWHsorJxJugPEJ1+x7KHW
	 7Oj8d7VeOrBCD6injvxiiHhM5ZG1rbYDna0g6MPvXk2qj8w7KhW4IRRA5qReIYMfYmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGVszPrQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D516D606A32F;
	Sat,  5 Dec 2026 13:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGVszPrQ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 081F51F00A07;
	Sat,  5 Dec 2026 13:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796478541;
	bh=EGWmLTmKWThv+jVpRNCD3OhHjfPMKknafP4+N8zI6Nk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QGVszPrQQ6ZVVhvYki6IUAt9PTUoPI+OH+SpHBaYxV7/wCF1oSogUPi59yXpTuQ8m
	 4++xkBTsApNBpsxym5bKDlMCbxz0GANAl6B732BEWgSWM6Php2wt+eL2PqwOxPUtKr
	 bnkxVPcPf2kEg9qyagMiOomP2G2FZLLzqtei659SXFcjNuVT5di9K3P4vXxD4tHW0z
	 nBQYQC+1t62tNUiUNQMmk9k8Qqr99qa1A/6lh9opE7KRVSgpY+57T5/iymRSaEepTg
	 6LI4R4sS3NKcgO8AHHoDqkrRf1E7wnJ05AAidILWvN5p7Ek1kzD/S7GzLAxTsK751i
	 X0moCecXAaNMA==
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
Subject: Re: [RFC PATCH v10 24/28] bpf: Register run LSM hooks
Date: Sat,  5 Dec 2026 15:48:57 +0200
Message-ID: <20261205134857.1870190-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-25-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org> <20261205032633.1702772-25-jarkko@kernel.org>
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

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index f41cebc1af4a..00358940e21f 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -16,7 +16,6 @@
 #include <linux/btf_ids.h>
 #include <linux/ima.h>
 #include <linux/bpf-cgroup.h>
-#include <linux/runfd.h>
=20
 /* For every LSM hook that allows attachment of BPF programs, declare a nop
  * function where a BPF program can be attached. Notably, we qualify each =
with
